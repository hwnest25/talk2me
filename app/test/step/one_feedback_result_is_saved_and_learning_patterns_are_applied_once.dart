import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: one feedback result is saved and learning patterns are applied once
Future<void> oneFeedbackResultIsSavedAndLearningPatternsAreAppliedOnce(WidgetTester tester) async {
  expect(await world.results(), hasLength(1));
  final patterns = await world.patterns();
  expect(patterns, hasLength(2));
  expect(patterns.every((p) => p.occurrences == 1), isTrue);
}
