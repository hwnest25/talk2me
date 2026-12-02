import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../support/world.dart';

/// Usage: I leave setup
Future<void> iLeaveSetup(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox.shrink()); // the learner closes the app
  await tester.pumpAndSettle();
}
