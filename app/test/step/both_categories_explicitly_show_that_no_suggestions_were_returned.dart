import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: both categories explicitly show that no suggestions were returned
Future<void> bothCategoriesExplicitlyShowThatNoSuggestionsWereReturned(WidgetTester tester) async {
  expect(find.text('No grammar suggestions were returned.'), findsOneWidget);
  expect(find.text('No vocabulary suggestions were returned.'), findsOneWidget);
}
