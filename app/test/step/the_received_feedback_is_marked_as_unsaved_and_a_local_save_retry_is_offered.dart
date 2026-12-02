import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: the received feedback is marked as unsaved and a local save retry is offered
Future<void> theReceivedFeedbackIsMarkedAsUnsavedAndALocalSaveRetryIsOffered(WidgetTester tester) async {
  expect(find.textContaining('not saved'), findsOneWidget);
  expect(find.text('Save again'), findsOneWidget);
  expect(find.text(tipText(grammarTip)), findsOneWidget); // the received result is kept
}
