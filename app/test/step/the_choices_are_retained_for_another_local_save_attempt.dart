import 'package:flutter_test/flutter_test.dart';
import 'package:talk2me/ui/onboarding/onboarding_screen.dart';

import '../support/world.dart';

/// Usage: the choices are retained for another local save attempt
Future<void> theChoicesAreRetainedForAnotherLocalSaveAttempt(WidgetTester tester) async {
  final vm = tester.widget<OnboardingScreen>(find.byType(OnboardingScreen)).viewModel;
  expect((vm.language, vm.level), ('English', 'Intermediate'));
  expect(find.text('Try again'), findsOneWidget);
}
