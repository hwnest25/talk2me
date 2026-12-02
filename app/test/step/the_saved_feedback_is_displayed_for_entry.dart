import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: the saved feedback is displayed for entry "entry-1"
Future<void> theSavedFeedbackIsDisplayedForEntry(WidgetTester tester, String name) async {
  expect(find.text((await world.entryNamed(name)).transcript!), findsOneWidget);
  expect(find.text(tipText(grammarTip)), findsOneWidget);
}
