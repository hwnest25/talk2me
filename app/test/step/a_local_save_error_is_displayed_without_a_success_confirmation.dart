import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: a local save error is displayed without a success confirmation
Future<void> aLocalSaveErrorIsDisplayedWithoutASuccessConfirmation(WidgetTester tester) async {
  expect(find.textContaining('could not be saved'), findsOneWidget);
  expect(find.text(world.transcriber.text), findsNothing);
}
