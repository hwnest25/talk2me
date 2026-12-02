import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: the saved audio and recoverable transcript are retained for local save retry
Future<void> theSavedAudioAndRecoverableTranscriptAreRetainedForLocalSaveRetry(WidgetTester tester) async {
  final entries = await world.entries();
  expect(entries, hasLength(1));
  expect(entries.single.transcriptionStatus, 'pending');
  // Retrying saves the kept transcript without transcribing again.
  await tapAndSettle(tester, 'Try again');
  expect((await world.entries()).single.transcript, world.transcriber.text);
  expect(world.transcriber.calls, 1);
}
