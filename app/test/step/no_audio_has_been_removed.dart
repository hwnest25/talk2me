import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: no audio has been removed
Future<void> noAudioHasBeenRemoved(WidgetTester tester) async {
  expect(world.recorder.deleted, isEmpty);
}
