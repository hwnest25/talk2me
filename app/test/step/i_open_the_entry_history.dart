import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: I open the entry history
Future<void> iOpenTheEntryHistory(WidgetTester tester) async {
  await world.snapshot(); // before the learner acts
  await tester.pumpWidget(world.app());
  await tester.pumpAndSettle();
  await tester.tap(find.byTooltip('History'));
  await tester.pumpAndSettle();
}
