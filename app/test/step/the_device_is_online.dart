import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: the device is online
Future<void> theDeviceIsOnline(WidgetTester tester) async {
  world.api.offline = false;
}
