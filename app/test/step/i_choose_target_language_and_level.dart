import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: I choose target language "English" and level "Intermediate"
Future<void> iChooseTargetLanguageAndLevel(WidgetTester tester, String language, String level) async {
  await tester.tap(find.text(language));
  await tester.tap(find.text(level));
  await tester.pumpAndSettle();
}
