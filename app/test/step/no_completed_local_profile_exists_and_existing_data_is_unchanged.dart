import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: no completed local profile exists and existing data is unchanged
Future<void> noCompletedLocalProfileExistsAndExistingDataIsUnchanged(WidgetTester tester) async {
  expect(await world.savedProfiles(), isEmpty);
  expect(await world.entries(), isEmpty);
}
