import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../support/world.dart';

/// Usage: the form retains language "English" and level "Beginner"
Future<void> theFormRetainsLanguageAndLevel(WidgetTester tester, String language, String level) async {
  expect(tester.widget<ChoiceChip>(find.widgetWithText(ChoiceChip, language)).selected, isTrue);
  expect(tester.widget<ChoiceChip>(find.widgetWithText(ChoiceChip, level)).selected, isTrue);
}
