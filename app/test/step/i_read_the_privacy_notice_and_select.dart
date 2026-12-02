import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: I read the privacy notice and select "Finish setup"
Future<void> iReadThePrivacyNoticeAndSelect(WidgetTester tester, String label) async {
  expect(find.textContaining('Your recordings stay on this phone'), findsOneWidget);
  await tapAndSettle(tester, label);
}
