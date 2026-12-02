import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: a transcription problem is explained with retry or leave options
Future<void> aTranscriptionProblemIsExplainedWithRetryOrLeaveOptions(WidgetTester tester) async {
  expect(find.textContaining('No speech was recognised'), findsOneWidget);
  expect(find.text('Try again'), findsOneWidget);
  expect(isEnabled(tester, 'Record'), isTrue); // leaving: the learner can simply move on
}
