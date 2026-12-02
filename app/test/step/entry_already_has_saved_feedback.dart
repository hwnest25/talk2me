import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: entry "entry-1" already has saved feedback
Future<void> entryAlreadyHasSavedFeedback(WidgetTester tester, String name) async {
  await world.feedback.save(await world.entryNamed(name), [grammarTip]);
}
