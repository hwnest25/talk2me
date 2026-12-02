import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: local transcription will return "Today I visited the park."
Future<void> localTranscriptionWillReturn(WidgetTester tester, String text) async {
  world.transcriber.text = text;
}
