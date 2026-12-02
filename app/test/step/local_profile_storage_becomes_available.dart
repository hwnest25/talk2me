import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: local profile storage becomes available
Future<void> localProfileStorageBecomesAvailable(WidgetTester tester) async {
  world.profiles.failNextSave = false;
}
