import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: the feedback service will return an unusable response
Future<void> theFeedbackServiceWillReturnAnUnusableResponse(WidgetTester tester) async {
  world.api.unusable = true;
}
