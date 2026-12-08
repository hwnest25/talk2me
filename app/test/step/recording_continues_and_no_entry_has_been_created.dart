import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: recording continues and no entry has been created
Future<void> recordingContinuesAndNoEntryHasBeenCreated(WidgetTester tester) async {
  expect(world.recorder.recording, isTrue);
  expect(find.textContaining('Recording 0:'), findsOneWidget);
  expect(await world.entries(), isEmpty);
}
