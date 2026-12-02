import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: a feedback failure is shown with "Try again" and "Back to journal"
Future<void> aFeedbackFailureIsShownWithAnd(WidgetTester tester, String retry, String leave) async {
  expect(find.textContaining('could not be loaded'), findsOneWidget);
  expect(find.text(retry), findsOneWidget);
  expect(find.text(leave), findsOneWidget);
}
