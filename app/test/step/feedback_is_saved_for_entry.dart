import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: feedback is saved for entry "entry-1"
Future<void> feedbackIsSavedForEntry(WidgetTester tester, String name) async {
  final results = await world.results();
  expect(results, hasLength(1));
  expect(results.single.entryId, (await world.entryNamed(name)).id);
}
