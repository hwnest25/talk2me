import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: the latest entry is recorded in "German"
Future<void> theLatestEntryIsRecordedIn(WidgetTester tester, String language) async {
  final latest = (await world.entries()).reduce((a, b) => a.id > b.id ? a : b);
  expect(latest.audioFile, 'entry-test.wav'); // the one just recorded
  expect(latest.targetLanguage, language);
}
