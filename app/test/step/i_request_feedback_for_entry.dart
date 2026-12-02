import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: I request feedback for entry "entry-1"
Future<void> iRequestFeedbackForEntry(WidgetTester tester, String name) async {
  await world.snapshot();
  await tester.pumpWidget(world.app());
  await tester.pumpAndSettle();
  expect(find.text((await world.entryNamed(name)).transcript!), findsOneWidget); // the journal shows this entry
  await tapAndSettle(tester, 'Get feedback');
}
