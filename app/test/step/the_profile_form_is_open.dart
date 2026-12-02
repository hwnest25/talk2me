import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: the profile form is open
Future<void> theProfileFormIsOpen(WidgetTester tester) async {
  await tester.pumpWidget(world.app());
  await tester.pumpAndSettle();
  expect(find.text('Continue'), findsOneWidget);
}
