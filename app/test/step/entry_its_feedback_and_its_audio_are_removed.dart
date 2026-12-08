import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: entry "entry-1", its feedback and its audio are removed
Future<void> entryItsFeedbackAndItsAudioAreRemoved(WidgetTester tester, String name) async {
  final before = world.entriesBefore.singleWhere((e) => e.audioFile == '$name.wav');
  expect((await world.entries()).where((e) => e.id == before.id), isEmpty);
  final results = await world.results();
  expect(results.where((r) => r.entryId == before.id), isEmpty);
  final remaining = {for (final r in results) r.id};
  expect((await world.suggestions()).where((s) => !remaining.contains(s.feedbackId)), isEmpty);
  expect(world.recorder.deleted, contains(before.audioFile));
}
