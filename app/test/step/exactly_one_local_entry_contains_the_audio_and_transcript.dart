import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: exactly one local entry contains the audio and transcript "Today I visited the park."
Future<void> exactlyOneLocalEntryContainsTheAudioAndTranscript(WidgetTester tester, String text) async {
  final entries = await world.entries();
  expect(entries, hasLength(1));
  expect(entries.single.audioFile, 'entry-test.wav');
  expect(entries.single.durationSeconds, 45);
  expect(entries.single.transcript, text);
  expect(entries.single.transcriptionStatus, 'complete');
}
