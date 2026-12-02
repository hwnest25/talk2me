import 'package:flutter_test/flutter_test.dart';

import '../support/world.dart';

/// Usage: the feedback service will return valid grammar and vocabulary suggestions
Future<void> theFeedbackServiceWillReturnValidGrammarAndVocabularySuggestions(WidgetTester tester) async {
  world.api.tips = [grammarTip, vocabularyTip];
}
