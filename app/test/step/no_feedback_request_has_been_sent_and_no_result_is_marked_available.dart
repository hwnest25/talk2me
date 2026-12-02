import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: no feedback request has been sent and no result is marked available
Future<void> noFeedbackRequestHasBeenSentAndNoResultIsMarkedAvailable(WidgetTester tester) async {
  expect(world.api.sent, isEmpty);
  expect(await world.results(), isEmpty);
}
