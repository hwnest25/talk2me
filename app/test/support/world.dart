import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:talk2me/app.dart';
import 'package:talk2me/data/database.dart';
import 'package:talk2me/data/repositories/feedback_repository.dart';
import 'package:talk2me/data/repositories/journal_repository.dart';
import 'package:talk2me/data/repositories/profile_repository.dart';
import 'package:talk2me/data/services/audio_recorder_service.dart';
import 'package:talk2me/data/services/feedback_api_client.dart';
import 'package:talk2me/data/services/transcription_service.dart';

/// Fresh, independent local state for each scenario; created in the beforeEach hook.
late World world;

class World {
  final db = AppDatabase(DatabaseConnection(NativeDatabase.memory(), closeStreamsSynchronously: true));
  late final profiles = FlakyProfiles(db);
  late final journal = FlakyJournal(db);
  final api = FakeApi();
  late final feedback = FlakyFeedback(db, api);
  final recorder = FakeRecorder();
  final transcriber = FakeTranscriber();

  /// Snapshots taken before the learner acts, compared by "unchanged" steps.
  List<JournalEntry> entriesBefore = [];
  List<LearnerProfile> profilesBefore = [];
  List<LearningPattern> patternsBefore = [];

  Widget app() => Talk2MeApp(
      profiles: profiles, journal: journal, feedback: feedback, recorder: recorder, transcriber: transcriber);

  Future<List<LearnerProfile>> savedProfiles() => db.select(db.learnerProfiles).get();
  Future<List<JournalEntry>> entries() => db.select(db.journalEntries).get();
  Future<List<FeedbackResult>> results() => db.select(db.feedbackResults).get();
  Future<List<LearningPattern>> patterns() => db.select(db.learningPatterns).get();
  Future<List<Suggestion>> suggestions() => db.select(db.suggestions).get();

  /// Scenario entries are named in the feature files ("entry-1"); the name is kept as the audio file name.
  Future<JournalEntry> entryNamed(String name) =>
      (db.select(db.journalEntries)..where((e) => e.audioFile.equals('$name.wav'))).getSingle();

  Future<void> addEntry(String name) async {
    final entry = await journal.createEntry((await profiles.getProfile())!, '$name.wav', 45);
    await journal.attachTranscript(entry.id, transcriber.text);
  }

  Future<void> snapshot() async {
    entriesBefore = await entries();
    profilesBefore = await savedProfiles();
    patternsBefore = await patterns();
  }
}

const Tip grammarTip = (
  category: 'grammar',
  original: 'I goed',
  suggested: 'I went',
  explanation: "'Go' is irregular: its past tense is 'went'.",
  pattern: 'irregular past tense',
);
const Tip vocabularyTip = (
  category: 'vocabulary',
  original: 'very big',
  suggested: 'huge',
  explanation: 'One precise word sounds more natural.',
  pattern: 'intensifier instead of precise adjective',
);

String tipText(Tip t) => '${t.original} → ${t.suggested}';

Future<void> tapAndSettle(WidgetTester tester, String label) async {
  // Scroll a control below the fold into view first, as a learner would; visible controls do not move.
  await Scrollable.ensureVisible(tester.element(find.text(label)),
      alignmentPolicy: ScrollPositionAlignmentPolicy.keepVisibleAtEnd);
  await tester.pump();
  await tester.tap(find.text(label));
  await tester.pumpAndSettle();
}

bool isEnabled(WidgetTester tester, String label) =>
    tester.widget<ButtonStyleButton>(find.ancestor(of: find.text(label), matching: find.bySubtype<ButtonStyleButton>()).first).onPressed !=
    null;

class FlakyProfiles extends ProfileRepository {
  FlakyProfiles(super.db);
  bool failNextSave = false;

  @override
  Future<void> createProfile(String language, String? level) async {
    if (failNextSave) {
      failNextSave = false;
      throw StateError('simulated storage failure');
    }
    return super.createProfile(language, level);
  }

  @override
  Future<void> updateProfile(int id, String language, String? level) async {
    if (failNextSave) {
      failNextSave = false;
      throw StateError('simulated storage failure');
    }
    return super.updateProfile(id, language, level);
  }

  bool failNextDelete = false;

  @override
  Future<List<String>> deleteAllData() async {
    if (failNextDelete) {
      failNextDelete = false;
      throw StateError('simulated storage failure');
    }
    return super.deleteAllData();
  }
}

class FlakyJournal extends JournalRepository {
  FlakyJournal(super.db);
  bool failNextEntrySave = false;
  bool failNextTranscriptSave = false;

  @override
  Future<JournalEntry> createEntry(LearnerProfile profile, String audioFile, int durationSeconds) async {
    if (failNextEntrySave) {
      failNextEntrySave = false;
      throw StateError('simulated storage failure');
    }
    return super.createEntry(profile, audioFile, durationSeconds);
  }

  @override
  Future<void> attachTranscript(int entryId, String text) async {
    if (failNextTranscriptSave) {
      failNextTranscriptSave = false;
      throw StateError('simulated storage failure');
    }
    return super.attachTranscript(entryId, text);
  }

  bool failNextDelete = false;

  @override
  Future<void> deleteEntry(JournalEntry entry) async {
    if (failNextDelete) {
      failNextDelete = false;
      throw StateError('simulated storage failure');
    }
    return super.deleteEntry(entry);
  }
}

class FlakyFeedback extends FeedbackRepository {
  FlakyFeedback(super.db, super.api);
  bool failNextSave = false;

  @override
  Future<void> save(JournalEntry entry, List<Tip> tips) async {
    if (failNextSave) {
      failNextSave = false;
      throw StateError('simulated storage failure');
    }
    return super.save(entry, tips);
  }
}

/// Stands in for the backend. `sent` holds everything that left the device.
class FakeApi implements FeedbackApiClient {
  int attempts = 0;
  final sent = <Map<String, Object?>>[];
  bool offline = false;
  bool unusable = false;
  List<Tip> tips = [];

  @override
  Future<List<Tip>> analyse(
      {required String transcript, required String language, String? level, required String summary}) async {
    attempts++;
    if (offline) throw FeedbackOffline();
    sent.add({'transcript': transcript, 'target_language': language, 'level': level, 'profile_summary': summary});
    if (unusable) throw FeedbackUnusable();
    return tips;
  }
}

class FakeRecorder implements AudioRecorderService {
  bool permission = true;
  bool recording = false;
  bool cancelled = false;

  @override
  Future<bool> hasPermission() async => permission;

  @override
  Future<String> start() async {
    recording = true;
    return 'entry-test.wav';
  }

  @override
  Future<void> stop() async => recording = false;

  @override
  Future<void> cancel() async {
    recording = false;
    cancelled = true;
  }

  /// Audio file names removed after a deletion.
  final deleted = <String>[];

  @override
  Future<void> deleteAudio(String name) async => deleted.add(name);
}

class FakeTranscriber implements TranscriptionService {
  String text = 'Today I visited the park.';
  int calls = 0;

  @override
  Future<bool> ensureModel() async => true;

  @override
  Future<String> transcribe(String audioFile, String language) async {
    calls++;
    return text;
  }
}
