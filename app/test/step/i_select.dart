import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: I select "Continue"
Future<void> iSelect(WidgetTester tester, String label) async {
  await tapAndSettle(tester, label);
}
