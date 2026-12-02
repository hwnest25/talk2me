import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: the next audio save will fail with the recording recoverable
Future<void> theNextAudioSaveWillFailWithTheRecordingRecoverable(WidgetTester tester) async {
  world.journal.failNextEntrySave = true;
}
