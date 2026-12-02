import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: the learner has completed local onboarding
Future<void> theLearnerHasCompletedLocalOnboarding(WidgetTester tester) async {
  await world.profiles.createProfile('English', 'Intermediate');
}
