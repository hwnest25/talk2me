import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: local profile storage is available
Future<void> localProfileStorageIsAvailable(WidgetTester tester) async {
  world.profiles.failNextSave = false;
}
