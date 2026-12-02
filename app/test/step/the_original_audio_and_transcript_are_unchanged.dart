import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: the original audio and transcript are unchanged
Future<void> theOriginalAudioAndTranscriptAreUnchanged(WidgetTester tester) async {
  expect(await world.entries(), world.entriesBefore);
}
