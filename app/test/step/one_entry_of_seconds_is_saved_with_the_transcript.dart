import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: one entry of 120 seconds is saved with the transcript "Today I visited the park."
Future<void> oneEntryOfSecondsIsSavedWithTheTranscript(WidgetTester tester, num seconds, String text) async {
  expect(world.recorder.recording, isFalse); // stopped by itself
  final entries = await world.entries();
  expect(entries, hasLength(1));
  expect(entries.single.durationSeconds, seconds.toInt());
  expect(entries.single.transcript, text);
  expect(entries.single.transcriptionStatus, 'complete');
}
