import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: I reopen the app
Future<void> iReopenTheApp(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox.shrink()); // the learner closes the app
  await tester.pumpAndSettle();
  await tester.pumpWidget(world.app());
  await tester.pumpAndSettle();
}
