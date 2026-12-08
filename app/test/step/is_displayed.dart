import 'package:flutter_test/flutter_test.dart';

/// Usage: "Changes not saved" is displayed
Future<void> isDisplayed(WidgetTester tester, String message) async {
  expect(find.textContaining(message), findsOneWidget);
}
