import 'package:flutter_test/flutter_test.dart';

/// Usage: the microphone permission problem is explained
Future<void> theMicrophonePermissionProblemIsExplained(WidgetTester tester) async {
  expect(find.textContaining('microphone access'), findsOneWidget);
}
