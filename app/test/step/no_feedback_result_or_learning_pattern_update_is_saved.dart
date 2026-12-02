import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: no feedback result or learning pattern update is saved
Future<void> noFeedbackResultOrLearningPatternUpdateIsSaved(WidgetTester tester) async {
  expect(await world.results(), isEmpty);
  expect(await world.patterns(), isEmpty);
}
