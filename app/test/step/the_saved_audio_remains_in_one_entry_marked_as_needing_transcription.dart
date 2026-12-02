import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: the saved audio remains in one entry marked as needing transcription
Future<void> theSavedAudioRemainsInOneEntryMarkedAsNeedingTranscription(WidgetTester tester) async {
  final entries = await world.entries();
  expect(entries, hasLength(1));
  expect(entries.single.audioFile, 'entry-test.wav');
  expect(entries.single.transcript, isNull);
  expect(entries.single.transcriptionStatus, 'pending');
  expect(find.text('Needs transcription'), findsOneWidget);
}
