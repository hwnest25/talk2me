import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: grammar and vocabulary suggestions are displayed for entry "entry-1"
Future<void> grammarAndVocabularySuggestionsAreDisplayedForEntry(WidgetTester tester, String name) async {
  expect(find.text((await world.entryNamed(name)).transcript!), findsOneWidget);
  expect(find.text(tipText(grammarTip)), findsOneWidget);
  expect(find.text(tipText(vocabularyTip)), findsOneWidget);
}
