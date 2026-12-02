import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: the device is online and local feedback storage is available
Future<void> theDeviceIsOnlineAndLocalFeedbackStorageIsAvailable(WidgetTester tester) async {
  world.api.offline = false;
  world.feedback.failNextSave = false;
}
