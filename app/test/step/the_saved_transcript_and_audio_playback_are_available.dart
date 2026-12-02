import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: the saved transcript and audio playback are available
Future<void> theSavedTranscriptAndAudioPlaybackAreAvailable(WidgetTester tester) async {
  expect(find.text(world.transcriber.text), findsOneWidget);
  expect(find.text('Play'), findsOneWidget);
}
