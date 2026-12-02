import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: feedback is unavailable until a non-empty transcript exists
Future<void> feedbackIsUnavailableUntilANonemptyTranscriptExists(WidgetTester tester) async {
  expect(isEnabled(tester, 'Get feedback'), isFalse);
}
