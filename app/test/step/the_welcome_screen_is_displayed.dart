import 'package:flutter_test/flutter_test.dart';

/// Usage: the welcome screen is displayed
Future<void> theWelcomeScreenIsDisplayed(WidgetTester tester) async {
  expect(find.text('Welcome to Talk2Me'), findsOneWidget);
  expect(find.text('Continue'), findsOneWidget);
}
