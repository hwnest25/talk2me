import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: the learning patterns sent with feedback requests are listed
Future<void> theLearningPatternsSentWithFeedbackRequestsAreListed(WidgetTester tester) async {
  final patterns = await world.patterns();
  expect(patterns, isNotEmpty);
  for (final p in patterns) {
    expect(find.text(p.pattern), findsOneWidget);
  }
}
