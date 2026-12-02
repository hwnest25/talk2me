import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: no learner data has been transmitted
Future<void> noLearnerDataHasBeenTransmitted(WidgetTester tester) async {
  expect(world.api.sent, isEmpty);
}
