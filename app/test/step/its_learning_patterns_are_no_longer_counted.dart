import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: its learning patterns are no longer counted
Future<void> itsLearningPatternsAreNoLongerCounted(WidgetTester tester) async {
  final pattern = grammarTip.pattern.trim().toLowerCase();
  expect(world.patternsBefore.where((p) => p.pattern == pattern), isNotEmpty);
  expect((await world.patterns()).where((p) => p.pattern == pattern), isEmpty);
}
