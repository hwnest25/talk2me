import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'database.g.dart';

// Tables follow SAD section 9. Generate database.g.dart with: dart run build_runner build

class LearnerProfiles extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get targetLanguage => text()();
  TextColumn get level => text().nullable()(); // null = "Not sure" (UC-O01 A2)
  DateTimeColumn get privacyNoticeAcknowledgedAt => dateTime()();
  DateTimeColumn get setupCompletedAt => dateTime()();
}

class JournalEntries extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get profileId => integer().references(LearnerProfiles, #id)();
  DateTimeColumn get createdAt => dateTime()();
  IntColumn get durationSeconds => integer()();
  TextColumn get targetLanguage => text()();
  TextColumn get audioFile => text()(); // file name inside the app's documents folder
  TextColumn get transcript => text().nullable()();
  TextColumn get transcriptionStatus => text()(); // pending | complete
}

class FeedbackResults extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get entryId => integer().unique().references(JournalEntries, #id)(); // one result per entry
  DateTimeColumn get createdAt => dateTime()();
}

class Suggestions extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get feedbackId => integer().references(FeedbackResults, #id)();
  TextColumn get category => text()(); // grammar | vocabulary
  TextColumn get originalText => text()();
  TextColumn get suggestedText => text()();
  TextColumn get explanation => text()();
  TextColumn get pattern => text()();
  IntColumn get position => integer()();
}

class LearningPatterns extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get profileId => integer().references(LearnerProfiles, #id)();
  TextColumn get category => text()();
  TextColumn get pattern => text()();
  IntColumn get occurrences => integer()();
  DateTimeColumn get lastSeenAt => dateTime()();
}

@DriftDatabase(tables: [LearnerProfiles, JournalEntries, FeedbackResults, Suggestions, LearningPatterns])
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? driftDatabase(name: 'talk2me'));

  @override
  int get schemaVersion => 1;
}
