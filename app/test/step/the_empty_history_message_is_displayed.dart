import 'package:flutter_test/flutter_test.dart';

/// Usage: the empty history message is displayed
Future<void> theEmptyHistoryMessageIsDisplayed(WidgetTester tester) async {
  expect(find.text('No entries yet. Record one from the journal.'), findsOneWidget);
}
