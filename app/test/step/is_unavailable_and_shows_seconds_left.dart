import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: "Stop and save" is unavailable and shows 20 seconds left
Future<void> isUnavailableAndShowsSecondsLeft(WidgetTester tester, String label, num seconds) async {
  final shown = '$label (in ${seconds.toInt()} s)';
  expect(find.text(shown), findsOneWidget);
  expect(isEnabled(tester, shown), isFalse);
}
