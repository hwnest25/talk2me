import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: I speak for 45 seconds and leave the app
Future<void> iSpeakForSecondsAndLeaveTheApp(WidgetTester tester, num seconds) async {
  expect(world.recorder.recording, isTrue);
  await tester.pump(Duration(seconds: seconds.toInt()));
  // The learner switches to another app, then comes back.
  for (final state in [AppLifecycleState.inactive, AppLifecycleState.hidden]) {
    tester.binding.handleAppLifecycleStateChanged(state);
  }
  await tester.pumpAndSettle();
  for (final state in [AppLifecycleState.inactive, AppLifecycleState.resumed]) {
    tester.binding.handleAppLifecycleStateChanged(state);
  }
  await tester.pumpAndSettle();
}
