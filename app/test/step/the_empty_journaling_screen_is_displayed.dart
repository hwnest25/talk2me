import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: the empty journaling screen is displayed
Future<void> theEmptyJournalingScreenIsDisplayed(WidgetTester tester) async {
  expect(find.text('Record'), findsOneWidget);
  expect(find.textContaining('No entries yet'), findsOneWidget);
}
