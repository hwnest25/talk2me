import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: I choose level "Intermediate" without a target language
Future<void> iChooseLevelWithoutATargetLanguage(WidgetTester tester, String level) async {
  await tester.tap(find.text(level));
  await tester.pumpAndSettle();
}
