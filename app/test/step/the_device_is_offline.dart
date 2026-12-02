import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: the device is offline
Future<void> theDeviceIsOffline(WidgetTester tester) async {
  world.api.offline = true;
}
