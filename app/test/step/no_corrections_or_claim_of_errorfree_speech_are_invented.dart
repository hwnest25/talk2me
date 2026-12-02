import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: no corrections or claim of error-free speech are invented
Future<void> noCorrectionsOrClaimOfErrorfreeSpeechAreInvented(WidgetTester tester) async {
  expect(find.textContaining('→'), findsNothing);
  expect(find.textContaining(RegExp('error-free|no mistakes|perfect', caseSensitive: false)), findsNothing);
}
