import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: the next entry deletion will fail
Future<void> theNextEntryDeletionWillFail(WidgetTester tester) async {
  world.journal.failNextDelete = true;
}
