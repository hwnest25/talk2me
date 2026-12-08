import 'package:flutter_test/flutter_test.dart';
import 'package:talk2me/ui/history/entry_history_screen.dart';

import '../support/world.dart';

/// Usage: I open entry "entry-1"
Future<void> iOpenEntry(WidgetTester tester, String name) async {
  await tester.tap(find.byKey(historyEntryKey((await world.entryNamed(name)).id)));
  await tester.pumpAndSettle();
}
