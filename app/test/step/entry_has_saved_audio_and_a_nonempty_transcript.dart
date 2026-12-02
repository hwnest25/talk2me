import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: entry "entry-1" has saved audio and a non-empty transcript
Future<void> entryHasSavedAudioAndANonemptyTranscript(WidgetTester tester, String name) async {
  await world.addEntry(name);
}
