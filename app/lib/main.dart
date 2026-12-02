import 'package:material_ui/material_ui.dart';

import 'app.dart';
import 'data/database.dart';
import 'data/repositories/feedback_repository.dart';
import 'data/repositories/journal_repository.dart';
import 'data/repositories/profile_repository.dart';
import 'data/services/audio_recorder_service.dart';
import 'data/services/feedback_api_client.dart';
import 'data/services/transcription_service.dart';

void main() {
  final db = AppDatabase();
  runApp(Talk2MeApp(
    profiles: ProfileRepository(db),
    journal: JournalRepository(db),
    feedback: FeedbackRepository(db, FeedbackApiClient()),
    recorder: AudioRecorderService(),
    transcriber: TranscriptionService(),
  ));
}
