import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: the next feedback save will fail with the result recoverable
Future<void> theNextFeedbackSaveWillFailWithTheResultRecoverable(WidgetTester tester) async {
  world.feedback.failNextSave = true;
}
