import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: exactly one completed profile is saved with language "English" and level "Intermediate"
Future<void> exactlyOneCompletedProfileIsSavedWithLanguageAndLevel(WidgetTester tester, String language, String level) async {
  final profiles = await world.savedProfiles();
  expect(profiles, hasLength(1));
  expect(profiles.single.targetLanguage, language);
  expect(profiles.single.level, level);
}
