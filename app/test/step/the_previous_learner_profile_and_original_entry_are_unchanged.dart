import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: the previous learner profile and original entry are unchanged
Future<void> thePreviousLearnerProfileAndOriginalEntryAreUnchanged(WidgetTester tester) async {
  expect(await world.savedProfiles(), world.profilesBefore);
  expect(await world.patterns(), world.patternsBefore);
  expect(await world.entries(), world.entriesBefore);
  expect(await world.results(), isEmpty);
}
