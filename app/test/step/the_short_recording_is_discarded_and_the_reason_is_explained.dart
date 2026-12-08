import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: the short recording is discarded and the reason is explained
Future<void> theShortRecordingIsDiscardedAndTheReasonIsExplained(WidgetTester tester) async {
  expect(world.recorder.cancelled, isTrue);
  expect(find.textContaining('shorter than 30 seconds'), findsOneWidget);
}
