import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: no audio or transcript has been transmitted
Future<void> noAudioOrTranscriptHasBeenTransmitted(WidgetTester tester) async {
  expect(world.api.sent, isEmpty);
}
