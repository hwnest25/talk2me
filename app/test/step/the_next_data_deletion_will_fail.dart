import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: the next data deletion will fail
Future<void> theNextDataDeletionWillFail(WidgetTester tester) async {
  world.profiles.failNextDelete = true;
}
