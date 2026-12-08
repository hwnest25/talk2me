import 'package:flutter_test/flutter_test.dart';

/// Usage: I go back to the journal
Future<void> iGoBackToTheJournal(WidgetTester tester) async {
  await tester.pageBack();
  await tester.pumpAndSettle();
  expect(find.text('Record'), findsOneWidget);
}
