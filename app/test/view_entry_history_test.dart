// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@Tags(['UC-P01'])
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import './hook/hooks.dart';
import './step/the_learner_has_completed_local_onboarding.dart';
import './step/entry_has_saved_audio_and_a_nonempty_transcript.dart';
import './step/entry_already_has_saved_feedback.dart';
import './step/i_open_the_entry_history.dart';
import './step/entries_and_are_listed_newest_first.dart';
import './step/entry_is_marked_as_having_feedback.dart';
import './step/i_open_entry.dart';
import './step/the_saved_transcript_and_audio_playback_are_available.dart';
import './step/no_audio_or_transcript_has_been_transmitted.dart';
import './step/the_empty_history_message_is_displayed.dart';
import './step/i_select.dart';
import './step/entry_its_feedback_and_its_audio_are_removed.dart';
import './step/its_learning_patterns_are_no_longer_counted.dart';
import './step/only_entry_is_listed.dart';
import './step/existing_entries_are_unchanged.dart';
import './step/no_audio_has_been_removed.dart';
import './step/the_next_entry_deletion_will_fail.dart';
import './step/is_displayed.dart';

void main() {
  setUpAll(() async {
    await Hooks.beforeAll();
  });
  tearDownAll(() async {
    await Hooks.afterAll();
  });

  group('''View entry history''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theLearnerHasCompletedLocalOnboarding(tester);
    }

    Future<void> beforeEach(String title, [List<String>? tags]) async {
      await Hooks.beforeEach(title, tags);
    }

    Future<void> afterEach(String title, bool success,
        [List<String>? tags]) async {
      await Hooks.afterEach(title, success, tags);
    }

    testWidgets('''Browse saved entries newest first''', (tester) async {
      var success = true;
      try {
        await beforeEach('''Browse saved entries newest first''', ['P01', 'happy']);
        await bddSetUp(tester);
        await entryHasSavedAudioAndANonemptyTranscript(tester, 'entry-1');
        await entryAlreadyHasSavedFeedback(tester, 'entry-1');
        await entryHasSavedAudioAndANonemptyTranscript(tester, 'entry-2');
        await iOpenTheEntryHistory(tester);
        await entriesAndAreListedNewestFirst(tester, 'entry-2', 'entry-1');
        await entryIsMarkedAsHavingFeedback(tester, 'entry-1');
        await iOpenEntry(tester, 'entry-1');
        await theSavedTranscriptAndAudioPlaybackAreAvailable(tester);
        await noAudioOrTranscriptHasBeenTransmitted(tester);
      } catch (_) {
        success = false;
        rethrow;
      } finally {
        await afterEach(
          '''Browse saved entries newest first''',
          success,
          ['P01', 'happy'],
        );
      }
    }, tags: ['P01', 'happy']);
    testWidgets('''Explain an empty history''', (tester) async {
      var success = true;
      try {
        await beforeEach('''Explain an empty history''', ['P02', 'A1']);
        await bddSetUp(tester);
        await iOpenTheEntryHistory(tester);
        await theEmptyHistoryMessageIsDisplayed(tester);
      } catch (_) {
        success = false;
        rethrow;
      } finally {
        await afterEach(
          '''Explain an empty history''',
          success,
          ['P02', 'A1'],
        );
      }
    }, tags: ['P02', 'A1']);
    testWidgets('''Delete an entry with its feedback and audio''', (tester) async {
      var success = true;
      try {
        await beforeEach('''Delete an entry with its feedback and audio''', ['P03', 'A2']);
        await bddSetUp(tester);
        await entryHasSavedAudioAndANonemptyTranscript(tester, 'entry-1');
        await entryAlreadyHasSavedFeedback(tester, 'entry-1');
        await entryHasSavedAudioAndANonemptyTranscript(tester, 'entry-2');
        await iOpenTheEntryHistory(tester);
        await iOpenEntry(tester, 'entry-1');
        await iSelect(tester, 'Delete entry');
        await iSelect(tester, 'Delete');
        await entryItsFeedbackAndItsAudioAreRemoved(tester, 'entry-1');
        await itsLearningPatternsAreNoLongerCounted(tester);
        await onlyEntryIsListed(tester, 'entry-2');
      } catch (_) {
        success = false;
        rethrow;
      } finally {
        await afterEach(
          '''Delete an entry with its feedback and audio''',
          success,
          ['P03', 'A2'],
        );
      }
    }, tags: ['P03', 'A2']);
    testWidgets('''Keep an entry when deletion is cancelled''', (tester) async {
      var success = true;
      try {
        await beforeEach('''Keep an entry when deletion is cancelled''', ['P04', 'A3']);
        await bddSetUp(tester);
        await entryHasSavedAudioAndANonemptyTranscript(tester, 'entry-1');
        await iOpenTheEntryHistory(tester);
        await iOpenEntry(tester, 'entry-1');
        await iSelect(tester, 'Delete entry');
        await iSelect(tester, 'Keep entry');
        await existingEntriesAreUnchanged(tester);
        await noAudioHasBeenRemoved(tester);
      } catch (_) {
        success = false;
        rethrow;
      } finally {
        await afterEach(
          '''Keep an entry when deletion is cancelled''',
          success,
          ['P04', 'A3'],
        );
      }
    }, tags: ['P04', 'A3']);
    testWidgets('''Retry a failed entry deletion''', (tester) async {
      var success = true;
      try {
        await beforeEach('''Retry a failed entry deletion''', ['P05', 'A4']);
        await bddSetUp(tester);
        await entryHasSavedAudioAndANonemptyTranscript(tester, 'entry-1');
        await entryAlreadyHasSavedFeedback(tester, 'entry-1');
        await theNextEntryDeletionWillFail(tester);
        await iOpenTheEntryHistory(tester);
        await iOpenEntry(tester, 'entry-1');
        await iSelect(tester, 'Delete entry');
        await iSelect(tester, 'Delete');
        await isDisplayed(tester, 'Entry not deleted');
        await existingEntriesAreUnchanged(tester);
        await noAudioHasBeenRemoved(tester);
        await iSelect(tester, 'Try again');
        await entryItsFeedbackAndItsAudioAreRemoved(tester, 'entry-1');
      } catch (_) {
        success = false;
        rethrow;
      } finally {
        await afterEach(
          '''Retry a failed entry deletion''',
          success,
          ['P05', 'A4'],
        );
      }
    }, tags: ['P05', 'A4']);
  });
}
