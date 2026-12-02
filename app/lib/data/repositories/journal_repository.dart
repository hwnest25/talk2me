import 'package:drift/drift.dart';

import '../database.dart';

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
}
