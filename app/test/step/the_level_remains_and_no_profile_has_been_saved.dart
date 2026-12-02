import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../support/world.dart';

/// Usage: the level remains "Intermediate" and no profile has been saved
Future<void> theLevelRemainsAndNoProfileHasBeenSaved(WidgetTester tester, String level) async {
  expect(tester.widget<ChoiceChip>(find.widgetWithText(ChoiceChip, level)).selected, isTrue);
  expect(await world.savedProfiles(), isEmpty);
}
