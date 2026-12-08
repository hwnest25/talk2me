import 'package:flutter_test/flutter_test.dart';
import 'package:talk2me/ui/history/entry_history_screen.dart';

import '../support/world.dart';

/// Usage: entry "entry-1" is marked as having feedback
Future<void> entryIsMarkedAsHavingFeedback(WidgetTester tester, String name) async {
  final row = find.byKey(historyEntryKey((await world.entryNamed(name)).id));
  expect(find.descendant(of: row, matching: find.text('Feedback saved')), findsOneWidget);
}
