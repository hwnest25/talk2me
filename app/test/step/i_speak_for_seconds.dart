import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: I speak for 10 seconds
Future<void> iSpeakForSeconds(WidgetTester tester, num seconds) async {
  expect(world.recorder.recording, isTrue);
  await tester.pump(Duration(seconds: seconds.toInt()));
  await tester.pumpAndSettle();
}
