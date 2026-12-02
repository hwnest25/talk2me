import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: recording has not started and no completed entry has been created
Future<void> recordingHasNotStartedAndNoCompletedEntryHasBeenCreated(WidgetTester tester) async {
  expect(world.recorder.recording, isFalse);
  expect(find.text('Record'), findsOneWidget);
  expect(await world.entries(), isEmpty);
}
