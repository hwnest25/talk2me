import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: "Profile not saved" is displayed and setup remains incomplete
Future<void> isDisplayedAndSetupRemainsIncomplete(WidgetTester tester, String message) async {
  expect(find.textContaining(message), findsOneWidget);
  expect(await world.savedProfiles(), isEmpty);
}
