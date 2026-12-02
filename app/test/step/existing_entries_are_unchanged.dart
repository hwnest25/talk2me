import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: existing entries are unchanged
Future<void> existingEntriesAreUnchanged(WidgetTester tester) async {
  final now = await world.entries();
  for (final before in world.entriesBefore) {
    expect(now, contains(before));
  }
}
