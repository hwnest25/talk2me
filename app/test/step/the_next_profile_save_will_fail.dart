import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: the next profile save will fail
Future<void> theNextProfileSaveWillFail(WidgetTester tester) async {
  world.profiles.failNextSave = true;
}
