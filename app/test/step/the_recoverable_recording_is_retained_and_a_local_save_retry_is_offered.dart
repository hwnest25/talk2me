import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: the recoverable recording is retained and a local save retry is offered
Future<void> theRecoverableRecordingIsRetainedAndALocalSaveRetryIsOffered(WidgetTester tester) async {
  expect(world.recorder.cancelled, isFalse);
  expect(find.text('Try again'), findsOneWidget);
}
