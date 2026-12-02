import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: I speak for 45 seconds and select "Stop and save"
Future<void> iSpeakForSecondsAndSelect(WidgetTester tester, num seconds, String label) async {
  expect(world.recorder.recording, isTrue);
  await tester.pump(Duration(seconds: seconds.toInt()));
  await tapAndSettle(tester, label);
}
