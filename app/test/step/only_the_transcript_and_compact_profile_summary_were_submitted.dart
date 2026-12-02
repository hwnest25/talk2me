import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: only the transcript and compact profile summary were submitted
Future<void> onlyTheTranscriptAndCompactProfileSummaryWereSubmitted(WidgetTester tester) async {
  expect(world.api.sent, hasLength(1));
  expect(world.api.sent.single.keys, unorderedEquals(['transcript', 'target_language', 'level', 'profile_summary']));
  expect(world.api.sent.single['transcript'], world.transcriber.text);
}
