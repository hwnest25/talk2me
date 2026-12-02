import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: the journaling screen is open
Future<void> theJournalingScreenIsOpen(WidgetTester tester) async {
  await tester.pumpWidget(world.app());
  await tester.pumpAndSettle();
  expect(find.text('Record'), findsOneWidget);
  await world.snapshot();
}
