import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: the next transcript save will fail with the transcript recoverable
Future<void> theNextTranscriptSaveWillFailWithTheTranscriptRecoverable(WidgetTester tester) async {
  world.journal.failNextTranscriptSave = true;
}
