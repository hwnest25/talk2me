import 'package:flutter_test/flutter_test.dart';
import 'package:talk2me/ui/history/entry_history_screen.dart';

import '../support/world.dart';

/// Usage: entries "entry-2" and "entry-1" are listed newest first
Future<void> entriesAndAreListedNewestFirst(WidgetTester tester, String newer, String older) async {
  final newerTop = tester.getTopLeft(find.byKey(historyEntryKey((await world.entryNamed(newer)).id))).dy;
  final olderTop = tester.getTopLeft(find.byKey(historyEntryKey((await world.entryNamed(older)).id))).dy;
  expect(newerTop, lessThan(olderTop));
}
