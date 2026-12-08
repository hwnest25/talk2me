import 'package:drift/drift.dart';

import '../database.dart';

/// One history row: an entry and whether feedback is saved for it (UC-P01).
typedef HistoryItem = ({JournalEntry entry, bool hasFeedback});

class JournalRepository {
  JournalRepository(this.db);
  final AppDatabase db;

  /// Saves the audio's entry before transcription starts (UC-J01 step 5).
  Future<JournalEntry> createEntry(LearnerProfile profile, String audioFile, int durationSeconds) async {
    final id = await db.into(db.journalEntries).insert(JournalEntriesCompanion.insert(
          profileId: profile.id,
          createdAt: DateTime.now(),
          durationSeconds: durationSeconds,
          targetLanguage: profile.targetLanguage,
          audioFile: audioFile,
          transcriptionStatus: 'pending',
        ));
    return getEntry(id);
  }

  Future<void> attachTranscript(int entryId, String text) =>
      (db.update(db.journalEntries)..where((e) => e.id.equals(entryId))).write(JournalEntriesCompanion(
        transcript: Value(text),
        transcriptionStatus: const Value('complete'),
      ));

  Future<JournalEntry> getEntry(int id) => (db.select(db.journalEntries)..where((e) => e.id.equals(id))).getSingle();

  Future<JournalEntry?> latestEntry() =>
      (db.select(db.journalEntries)..orderBy([(e) => OrderingTerm.desc(e.id)])..limit(1)).getSingleOrNull();

  /// All entries, newest first, each with its feedback status (UC-P01 step 2).
  Future<List<HistoryItem>> history() async {
    final query = db.select(db.journalEntries).join([
      leftOuterJoin(db.feedbackResults, db.feedbackResults.entryId.equalsExp(db.journalEntries.id)),
    ])
      ..orderBy([OrderingTerm.desc(db.journalEntries.id)]);
    return [
      for (final row in await query.get())
        (entry: row.readTable(db.journalEntries), hasFeedback: row.readTableOrNull(db.feedbackResults) != null),
    ];
  }

  Future<int> countEntries() {
    final count = countAll();
    return (db.selectOnly(db.journalEntries)..addColumns([count])).map((row) => row.read(count)!).getSingle();
  }

  /// Removes the entry, its feedback and the pattern counts that feedback added, all or nothing
  /// (UC-P01 A2, A4). The audio file is removed separately, after this has committed.
  Future<void> deleteEntry(JournalEntry entry) => db.transaction(() async {
        final result =
            await (db.select(db.feedbackResults)..where((f) => f.entryId.equals(entry.id))).getSingleOrNull();
        if (result != null) {
          final suggestions = await (db.select(db.suggestions)..where((s) => s.feedbackId.equals(result.id))).get();
          for (final s in suggestions) {
            final pattern = s.pattern.trim().toLowerCase(); // stored this way by FeedbackRepository.save
            final counted = await (db.select(db.learningPatterns)
                  ..where((p) =>
                      p.profileId.equals(entry.profileId) & p.category.equals(s.category) & p.pattern.equals(pattern)))
                .getSingleOrNull();
            if (counted == null) continue;
            if (counted.occurrences > 1) {
              await db.update(db.learningPatterns).replace(counted.copyWith(occurrences: counted.occurrences - 1));
            } else {
              await (db.delete(db.learningPatterns)..where((p) => p.id.equals(counted.id))).go();
            }
          }
          await (db.delete(db.suggestions)..where((s) => s.feedbackId.equals(result.id))).go();
          await (db.delete(db.feedbackResults)..where((f) => f.id.equals(result.id))).go();
        }
        await (db.delete(db.journalEntries)..where((e) => e.id.equals(entry.id))).go();
      });
}
