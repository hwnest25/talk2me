import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: the target language field shows a validation error
Future<void> theTargetLanguageFieldShowsAValidationError(WidgetTester tester) async {
  expect(find.text('Choose a target language.'), findsOneWidget);
}
