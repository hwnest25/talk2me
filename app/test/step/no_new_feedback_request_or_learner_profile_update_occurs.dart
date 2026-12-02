import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: no new feedback request or learner profile update occurs
Future<void> noNewFeedbackRequestOrLearnerProfileUpdateOccurs(WidgetTester tester) async {
  expect(world.api.attempts, 0);
  expect(await world.patterns(), world.patternsBefore);
}
