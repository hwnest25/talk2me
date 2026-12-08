import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: I open my profile
Future<void> iOpenMyProfile(WidgetTester tester) async {
  await world.snapshot(); // before the learner acts
  await tester.pumpWidget(world.app());
  await tester.pumpAndSettle();
  await tester.tap(find.byTooltip('Profile'));
  await tester.pumpAndSettle();
}
