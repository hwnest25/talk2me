import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: no local data or audio remains
Future<void> noLocalDataOrAudioRemains(WidgetTester tester) async {
  expect(await world.savedProfiles(), isEmpty);
  expect(await world.entries(), isEmpty);
  expect(await world.results(), isEmpty);
  expect(await world.suggestions(), isEmpty);
  expect(await world.patterns(), isEmpty);
  expect(world.recorder.deleted, containsAll(world.entriesBefore.map((e) => e.audioFile)));
}
