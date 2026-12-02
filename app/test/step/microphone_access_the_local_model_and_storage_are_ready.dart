import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: microphone access, the local model and storage are ready
Future<void> microphoneAccessTheLocalModelAndStorageAreReady(WidgetTester tester) async {
  world.recorder.permission = true;
  world.journal
    ..failNextEntrySave = false
    ..failNextTranscriptSave = false;
}
