import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:talk2me/ui/history/entry_history_screen.dart';

import '../support/world.dart';

/// Usage: only entry "entry-2" is listed
Future<void> onlyEntryIsListed(WidgetTester tester, String name) async {
  expect(find.byKey(historyEntryKey((await world.entryNamed(name)).id)), findsOneWidget);
  final rows = find.byWidgetPredicate((w) => w.key is ValueKey<String> && (w.key! as ValueKey<String>).value.startsWith('history-entry-'));
  expect(rows, findsOneWidget);
}
