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

  /// The learner's five most frequent mistake patterns, sent with each feedback request.
  Future<String> compactSummary(LearnerProfile profile) async {
    final top = await (db.select(db.learningPatterns)
          ..where((p) => p.profileId.equals(profile.id))
          ..orderBy([(p) => OrderingTerm.desc(p.occurrences)])
          ..limit(5))
        .get();
    return top.map((p) => '${p.pattern} (${p.category}, ${p.occurrences}x)').join('; ');
  }
}
