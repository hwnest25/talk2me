import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: local transcription will return no recognised speech
Future<void> localTranscriptionWillReturnNoRecognisedSpeech(WidgetTester tester) async {
  world.transcriber.text = '';
}
