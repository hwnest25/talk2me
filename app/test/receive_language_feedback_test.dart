// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@Tags(['UC-F01'])
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import './hook/hooks.dart';
import './step/the_learner_has_completed_local_onboarding.dart';
import './step/entry_has_saved_audio_and_a_nonempty_transcript.dart';
import './step/entry_has_no_saved_feedback.dart';
import './step/the_device_is_online_and_local_feedback_storage_is_available.dart';
import './step/the_feedback_service_will_return_valid_grammar_and_vocabulary_suggestions.dart';
import './step/i_request_feedback_for_entry.dart';
import './step/grammar_and_vocabulary_suggestions_are_displayed_for_entry.dart';
import './step/one_feedback_result_is_saved_and_learning_patterns_are_applied_once.dart';
import './step/only_the_transcript_and_compact_profile_summary_were_submitted.dart';
import './step/the_original_audio_and_transcript_are_unchanged.dart';
import './step/entry_already_has_saved_feedback.dart';
import './step/the_device_is_offline.dart';
import './step/the_saved_feedback_is_displayed_for_entry.dart';
import './step/no_new_feedback_request_or_learner_profile_update_occurs.dart';
import './step/the_need_for_internet_access_is_explained_with_retry_or_leave_options.dart';
import './step/no_feedback_request_has_been_sent_and_no_result_is_marked_available.dart';
import './step/the_feedback_service_will_return_an_unusable_response.dart';
import './step/a_feedback_failure_is_shown_with_and.dart';
import './step/no_feedback_result_or_learning_pattern_update_is_saved.dart';
import './step/the_feedback_service_will_return_valid_empty_grammar_and_vocabulary_lists.dart';
import './step/feedback_is_saved_for_entry.dart';
import './step/both_categories_explicitly_show_that_no_suggestions_were_returned.dart';
import './step/no_corrections_or_claim_of_errorfree_speech_are_invented.dart';
import './step/the_device_is_online.dart';
import './step/the_next_feedback_save_will_fail_with_the_result_recoverable.dart';
import './step/the_received_feedback_is_marked_as_unsaved_and_a_local_save_retry_is_offered.dart';
import './step/the_previous_learner_profile_and_original_entry_are_unchanged.dart';

void main() {
  setUpAll(() async {
    await Hooks.beforeAll();
  });
  tearDownAll(() async {
    await Hooks.afterAll();
  });

  group('''Receive language feedback''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theLearnerHasCompletedLocalOnboarding(tester);
      await entryHasSavedAudioAndANonemptyTranscript(tester, 'entry-1');
    }

    Future<void> beforeEach(String title, [List<String>? tags]) async {
      await Hooks.beforeEach(title, tags);
    }

    Future<void> afterEach(String title, bool success,
        [List<String>? tags]) async {
      await Hooks.afterEach(title, success, tags);
    }

    testWidgets('''Save and display new language feedback''', (tester) async {
      var success = true;
      try {
        await beforeEach(
            '''Save and display new language feedback''', ['F01', 'happy']);
        await bddSetUp(tester);
        await entryHasNoSavedFeedback(tester, 'entry-1');
        await theDeviceIsOnlineAndLocalFeedbackStorageIsAvailable(tester);
        await theFeedbackServiceWillReturnValidGrammarAndVocabularySuggestions(
            tester);
        await iRequestFeedbackForEntry(tester, 'entry-1');
        await grammarAndVocabularySuggestionsAreDisplayedForEntry(
            tester, 'entry-1');
        await oneFeedbackResultIsSavedAndLearningPatternsAreAppliedOnce(tester);
        await onlyTheTranscriptAndCompactProfileSummaryWereSubmitted(tester);
        await theOriginalAudioAndTranscriptAreUnchanged(tester);
      } catch (_) {
        success = false;
        rethrow;
      } finally {
        await afterEach(
          '''Save and display new language feedback''',
          success,
          ['F01', 'happy'],
        );
      }
    }, tags: ['F01', 'happy']);
    testWidgets('''Read saved feedback while offline''', (tester) async {
      var success = true;
      try {
        await beforeEach(
            '''Read saved feedback while offline''', ['F02', 'A1', 'read']);
        await bddSetUp(tester);
        await entryAlreadyHasSavedFeedback(tester, 'entry-1');
        await theDeviceIsOffline(tester);
        await iRequestFeedbackForEntry(tester, 'entry-1');
        await theSavedFeedbackIsDisplayedForEntry(tester, 'entry-1');
        await noNewFeedbackRequestOrLearnerProfileUpdateOccurs(tester);
      } catch (_) {
        success = false;
        rethrow;
      } finally {
        await afterEach(
          '''Read saved feedback while offline''',
          success,
          ['F02', 'A1', 'read'],
        );
      }
    }, tags: ['F02', 'A1', 'read']);
    testWidgets('''Defer new feedback while offline''', (tester) async {
      var success = true;
      try {
        await beforeEach('''Defer new feedback while offline''', ['F03', 'A3']);
        await bddSetUp(tester);
        await entryHasNoSavedFeedback(tester, 'entry-1');
        await theDeviceIsOffline(tester);
        await iRequestFeedbackForEntry(tester, 'entry-1');
        await theNeedForInternetAccessIsExplainedWithRetryOrLeaveOptions(
            tester);
        await noFeedbackRequestHasBeenSentAndNoResultIsMarkedAvailable(tester);
        await theOriginalAudioAndTranscriptAreUnchanged(tester);
      } catch (_) {
        success = false;
        rethrow;
      } finally {
        await afterEach(
          '''Defer new feedback while offline''',
          success,
          ['F03', 'A3'],
        );
      }
    }, tags: ['F03', 'A3']);
    testWidgets('''Reject an unusable feedback response''', (tester) async {
      var success = true;
      try {
        await beforeEach(
            '''Reject an unusable feedback response''', ['F04', 'A4']);
        await bddSetUp(tester);
        await entryHasNoSavedFeedback(tester, 'entry-1');
        await theDeviceIsOnlineAndLocalFeedbackStorageIsAvailable(tester);
        await theFeedbackServiceWillReturnAnUnusableResponse(tester);
        await iRequestFeedbackForEntry(tester, 'entry-1');
        await aFeedbackFailureIsShownWithAnd(
            tester, 'Try again', 'Back to journal');
        await noFeedbackResultOrLearningPatternUpdateIsSaved(tester);
        await theOriginalAudioAndTranscriptAreUnchanged(tester);
      } catch (_) {
        success = false;
        rethrow;
      } finally {
        await afterEach(
          '''Reject an unusable feedback response''',
          success,
          ['F04', 'A4'],
        );
      }
    }, tags: ['F04', 'A4']);
    testWidgets('''Accept valid feedback with empty suggestion lists''',
        (tester) async {
      var success = true;
      try {
        await beforeEach(
            '''Accept valid feedback with empty suggestion lists''',
            ['F05', 'A5']);
        await bddSetUp(tester);
        await entryHasNoSavedFeedback(tester, 'entry-1');
        await theDeviceIsOnlineAndLocalFeedbackStorageIsAvailable(tester);
        await theFeedbackServiceWillReturnValidEmptyGrammarAndVocabularyLists(
            tester);
        await iRequestFeedbackForEntry(tester, 'entry-1');
        await feedbackIsSavedForEntry(tester, 'entry-1');
        await bothCategoriesExplicitlyShowThatNoSuggestionsWereReturned(tester);
        await noCorrectionsOrClaimOfErrorfreeSpeechAreInvented(tester);
        await theOriginalAudioAndTranscriptAreUnchanged(tester);
      } catch (_) {
        success = false;
        rethrow;
      } finally {
        await afterEach(
          '''Accept valid feedback with empty suggestion lists''',
          success,
          ['F05', 'A5'],
        );
      }
    }, tags: ['F05', 'A5']);
    testWidgets('''Mark received feedback as unsaved after a storage failure''',
        (tester) async {
      var success = true;
      try {
        await beforeEach(
            '''Mark received feedback as unsaved after a storage failure''',
            ['F06', 'A6']);
        await bddSetUp(tester);
        await entryHasNoSavedFeedback(tester, 'entry-1');
        await theDeviceIsOnline(tester);
        await theFeedbackServiceWillReturnValidGrammarAndVocabularySuggestions(
            tester);
        await theNextFeedbackSaveWillFailWithTheResultRecoverable(tester);
        await iRequestFeedbackForEntry(tester, 'entry-1');
        await theReceivedFeedbackIsMarkedAsUnsavedAndALocalSaveRetryIsOffered(
            tester);
        await thePreviousLearnerProfileAndOriginalEntryAreUnchanged(tester);
      } catch (_) {
        success = false;
        rethrow;
      } finally {
        await afterEach(
          '''Mark received feedback as unsaved after a storage failure''',
          success,
          ['F06', 'A6'],
        );
      }
    }, tags: ['F06', 'A6']);
  });
}
