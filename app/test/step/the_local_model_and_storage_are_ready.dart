import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: the local model and storage are ready
Future<void> theLocalModelAndStorageAreReady(WidgetTester tester) async {
  world.journal.failNextEntrySave = false;
}
