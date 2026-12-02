import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: the feedback service will return valid empty grammar and vocabulary lists
Future<void> theFeedbackServiceWillReturnValidEmptyGrammarAndVocabularyLists(WidgetTester tester) async {
  world.api.tips = [];
}
