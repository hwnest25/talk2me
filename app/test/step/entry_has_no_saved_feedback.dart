import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: entry "entry-1" has no saved feedback
Future<void> entryHasNoSavedFeedback(WidgetTester tester, String name) async {
  expect(await world.feedback.getSaved((await world.entryNamed(name)).id), isNull);
}
