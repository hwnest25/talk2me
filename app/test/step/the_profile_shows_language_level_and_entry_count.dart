import 'package:flutter_test/flutter_test.dart';
import 'package:talk2me/ui/profile/profile_screen.dart';

/// Usage: the profile shows language "English", level "Intermediate" and entry count 1
Future<void> theProfileShowsLanguageLevelAndEntryCount(
    WidgetTester tester, String language, String level, num count) async {
  expect(find.descendant(of: find.byKey(profileLanguageKey), matching: find.text(language)), findsOneWidget);
  expect(find.descendant(of: find.byKey(profileLevelKey), matching: find.text(level)), findsOneWidget);
  expect(find.descendant(of: find.byKey(profileEntriesKey), matching: find.text('${count.toInt()}')), findsOneWidget);
}
