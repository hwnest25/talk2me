import 'package:drift/drift.dart';

import '../database.dart';

class ProfileRepository {
  ProfileRepository(this.db);
  final AppDatabase db;

  Future<LearnerProfile?> getProfile() => (db.select(db.learnerProfiles)..limit(1)).getSingleOrNull();

  /// Saves the completed profile in one row, so it is never half-saved (UC-O01 step 8).
  Future<void> createProfile(String language, String? level) async {
    final now = DateTime.now();
    await db.into(db.learnerProfiles).insert(LearnerProfilesCompanion.insert(
          targetLanguage: language,
          level: Value(level),
          privacyNoticeAcknowledgedAt: now,
          setupCompletedAt: now,
        ));
  }

  /// Changes the language and level of the one saved profile (UC-P02 step 7).
  Future<void> updateProfile(int id, String language, String? level) async {
    final changed = await (db.update(db.learnerProfiles)..where((p) => p.id.equals(id)))
        .write(LearnerProfilesCompanion(targetLanguage: Value(language), level: Value(level)));
    if (changed != 1) throw StateError('Profile $id not found');
  }

  /// The learner's five most frequent mistake patterns. UC-P02 shows the same ones.
  Future<List<LearningPattern>> topPatterns(LearnerProfile profile) => (db.select(db.learningPatterns)
        ..where((p) => p.profileId.equals(profile.id))
        ..orderBy([(p) => OrderingTerm.desc(p.occurrences)])
        ..limit(5))
      .get();

  /// Sent with each feedback request.
  Future<String> compactSummary(LearnerProfile profile) async =>
      (await topPatterns(profile)).map((p) => '${p.pattern} (${p.category}, ${p.occurrences}x)').join('; ');

  /// Deletes the profile and everything recorded under it, all or nothing (UC-P02 A3, A5).
  /// Returns the audio file names to remove once this has committed.
  Future<List<String>> deleteAllData() => db.transaction(() async {
        final audio = [for (final e in await db.select(db.journalEntries).get()) e.audioFile];
        await db.delete(db.suggestions).go();
        await db.delete(db.feedbackResults).go();
        await db.delete(db.learningPatterns).go();
        await db.delete(db.journalEntries).go();
        await db.delete(db.learnerProfiles).go();
        return audio;
      });
}
