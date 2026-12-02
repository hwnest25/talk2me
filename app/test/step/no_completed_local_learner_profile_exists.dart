import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: no completed local learner profile exists
Future<void> noCompletedLocalLearnerProfileExists(WidgetTester tester) async {
  expect(await world.savedProfiles(), isEmpty);
}
