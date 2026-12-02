import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: feedback can be requested separately
Future<void> feedbackCanBeRequestedSeparately(WidgetTester tester) async {
  expect(isEnabled(tester, 'Get feedback'), isTrue);
  expect(world.api.attempts, 0);
}
