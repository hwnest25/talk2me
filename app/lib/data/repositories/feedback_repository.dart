import 'package:drift/drift.dart';

import '../database.dart';
import '../services/feedback_api_client.dart';

class FeedbackRepository {
  FeedbackRepository(this.db, this.api);
  final AppDatabase db;
  final FeedbackApiClient api;

  /// Saved feedback for an entry, or null if none was saved (UC-F01 A1).
  Future<List<Tip>?> getSaved(int entryId) async {
    final result =
        await (db.select(db.feedbackResults)..where((f) => f.entryId.equals(entryId))).getSingleOrNull();
    if (result == null) return null;
    final rows = await (db.select(db.suggestions)
          ..where((s) => s.feedbackId.equals(result.id))
          ..orderBy([(s) => OrderingTerm.asc(s.position)]))
        .get();
    return [
      for (final s in rows)
        (
          category: s.category,
          original: s.originalText,
          suggested: s.suggestedText,
          explanation: s.explanation,
          pattern: s.pattern
        )
    ];
  }

  Future<List<Tip>> request(JournalEntry entry, LearnerProfile profile, String summary) =>
      api.analyse(transcript: entry.transcript!, language: entry.targetLanguage, level: profile.level, summary: summary);

  /// Saves the result and counts its patterns in one transaction. The unique entry_id
  /// makes a second save fail, so learning patterns are applied once (UC-F01 step 6).
  Future<void> save(JournalEntry entry, List<Tip> tips) => db.transaction(() async {
        final now = DateTime.now();
        final feedbackId =
            await db.into(db.feedbackResults).insert(FeedbackResultsCompanion.insert(entryId: entry.id, createdAt: now));
        for (final (i, t) in tips.indexed) {
          await db.into(db.suggestions).insert(SuggestionsCompanion.insert(
                feedbackId: feedbackId,
                category: t.category,
                originalText: t.original,
                suggestedText: t.suggested,
                explanation: t.explanation,
                pattern: t.pattern,
                position: i,
              ));
          final pattern = t.pattern.trim().toLowerCase();
          final existing = await (db.select(db.learningPatterns)
                ..where((p) =>
                    p.profileId.equals(entry.profileId) & p.category.equals(t.category) & p.pattern.equals(pattern)))
              .getSingleOrNull();
          if (existing == null) {
            await db.into(db.learningPatterns).insert(LearningPatternsCompanion.insert(
                profileId: entry.profileId, category: t.category, pattern: pattern, occurrences: 1, lastSeenAt: now));
          } else {
            await db.update(db.learningPatterns).replace(existing.copyWith(occurrences: existing.occurrences + 1, lastSeenAt: now));
          }
        }
      });
}
