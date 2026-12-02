import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: microphone permission is denied
Future<void> microphonePermissionIsDenied(WidgetTester tester) async {
  world.recorder.permission = false;
}
