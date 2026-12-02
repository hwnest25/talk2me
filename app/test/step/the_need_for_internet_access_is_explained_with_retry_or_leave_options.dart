import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: the need for internet access is explained with retry or leave options
Future<void> theNeedForInternetAccessIsExplainedWithRetryOrLeaveOptions(WidgetTester tester) async {
  expect(find.textContaining('internet connection'), findsOneWidget);
  expect(find.text('Try again'), findsOneWidget);
  expect(find.text('Back to journal'), findsOneWidget);
}
