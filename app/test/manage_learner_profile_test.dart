// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@Tags(['UC-P02'])
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import './hook/hooks.dart';
import './step/the_learner_has_completed_local_onboarding.dart';
import './step/entry_has_saved_audio_and_a_nonempty_transcript.dart';
import './step/entry_already_has_saved_feedback.dart';
import './step/i_open_my_profile.dart';
import './step/the_profile_shows_language_level_and_entry_count.dart';
import './step/the_learning_patterns_sent_with_feedback_requests_are_listed.dart';
import './step/no_learner_data_has_been_transmitted.dart';
import './step/i_select.dart';
import './step/i_choose_target_language_and_level.dart';
import './step/exactly_one_completed_profile_is_saved_with_language_and_level.dart';
import './step/existing_entries_are_unchanged.dart';
import './step/i_go_back_to_the_journal.dart';
import './step/i_speak_for_seconds_and_select.dart';
import './step/the_latest_entry_is_recorded_in.dart';
import './step/the_next_profile_save_will_fail.dart';
import './step/is_displayed.dart';
import './step/no_local_data_or_audio_remains.dart';
import './step/the_welcome_screen_is_displayed.dart';
import './step/the_next_data_deletion_will_fail.dart';

void main() {
  setUpAll(() async {
    await Hooks.beforeAll();
  });
  tearDownAll(() async {
    await Hooks.afterAll();
  });

  group('''Manage learner profile''', () {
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

    testWidgets('''Show the profile and what feedback requests include''', (tester) async {
      var success = true;
      try {
        await beforeEach('''Show the profile and what feedback requests include''', ['P06', 'happy']);
        await bddSetUp(tester);
        await entryHasSavedAudioAndANonemptyTranscript(tester, 'entry-1');
        await entryAlreadyHasSavedFeedback(tester, 'entry-1');
        await iOpenMyProfile(tester);
        await theProfileShowsLanguageLevelAndEntryCount(tester, 'English', 'Intermediate', 1);
        await theLearningPatternsSentWithFeedbackRequestsAreListed(tester);
        await noLearnerDataHasBeenTransmitted(tester);
      } catch (_) {
        success = false;
        rethrow;
      } finally {
        await afterEach(
          '''Show the profile and what feedback requests include''',
          success,
          ['P06', 'happy'],
        );
      }
    }, tags: ['P06', 'happy']);
    testWidgets('''Change language and level for new entries''', (tester) async {
      var success = true;
      try {
        await beforeEach('''Change language and level for new entries''', ['P07', 'happy']);
        await bddSetUp(tester);
        await entryHasSavedAudioAndANonemptyTranscript(tester, 'entry-1');
        await iOpenMyProfile(tester);
        await iSelect(tester, 'Edit profile');
        await iChooseTargetLanguageAndLevel(tester, 'German', 'Advanced');
        await iSelect(tester, 'Save changes');
        await exactlyOneCompletedProfileIsSavedWithLanguageAndLevel(tester, 'German', 'Advanced');
        await theProfileShowsLanguageLevelAndEntryCount(tester, 'German', 'Advanced', 1);
        await existingEntriesAreUnchanged(tester);
        await iGoBackToTheJournal(tester);
        await iSelect(tester, 'Record');
        await iSpeakForSecondsAndSelect(tester, 45, 'Stop and save');
        await theLatestEntryIsRecordedIn(tester, 'German');
      } catch (_) {
        success = false;
        rethrow;
      } finally {
        await afterEach(
          '''Change language and level for new entries''',
          success,
          ['P07', 'happy'],
        );
      }
    }, tags: ['P07', 'happy']);
    testWidgets('''Discard unsaved profile changes''', (tester) async {
      var success = true;
      try {
        await beforeEach('''Discard unsaved profile changes''', ['P08', 'A1']);
        await bddSetUp(tester);
        await iOpenMyProfile(tester);
        await iSelect(tester, 'Edit profile');
        await iChooseTargetLanguageAndLevel(tester, 'German', 'Beginner');
        await iSelect(tester, 'Cancel');
        await theProfileShowsLanguageLevelAndEntryCount(tester, 'English', 'Intermediate', 0);
        await exactlyOneCompletedProfileIsSavedWithLanguageAndLevel(tester, 'English', 'Intermediate');
      } catch (_) {
        success = false;
        rethrow;
      } finally {
        await afterEach(
          '''Discard unsaved profile changes''',
          success,
          ['P08', 'A1'],
        );
      }
    }, tags: ['P08', 'A1']);
    testWidgets('''Retry a failed profile update''', (tester) async {
      var success = true;
      try {
        await beforeEach('''Retry a failed profile update''', ['P09', 'A2']);
        await bddSetUp(tester);
        await theNextProfileSaveWillFail(tester);
        await iOpenMyProfile(tester);
        await iSelect(tester, 'Edit profile');
        await iChooseTargetLanguageAndLevel(tester, 'German', 'Advanced');
        await iSelect(tester, 'Save changes');
        await isDisplayed(tester, 'Changes not saved');
        await exactlyOneCompletedProfileIsSavedWithLanguageAndLevel(tester, 'English', 'Intermediate');
        await iSelect(tester, 'Try again');
        await exactlyOneCompletedProfileIsSavedWithLanguageAndLevel(tester, 'German', 'Advanced');
      } catch (_) {
        success = false;
        rethrow;
      } finally {
        await afterEach(
          '''Retry a failed profile update''',
          success,
          ['P09', 'A2'],
        );
      }
    }, tags: ['P09', 'A2']);
    testWidgets('''Delete all local data''', (tester) async {
      var success = true;
      try {
        await beforeEach('''Delete all local data''', ['P10', 'A3']);
        await bddSetUp(tester);
        await entryHasSavedAudioAndANonemptyTranscript(tester, 'entry-1');
        await entryAlreadyHasSavedFeedback(tester, 'entry-1');
        await iOpenMyProfile(tester);
        await iSelect(tester, 'Delete all my data');
        await iSelect(tester, 'Delete everything');
        await noLocalDataOrAudioRemains(tester);
        await theWelcomeScreenIsDisplayed(tester);
      } catch (_) {
        success = false;
        rethrow;
      } finally {
        await afterEach(
          '''Delete all local data''',
          success,
          ['P10', 'A3'],
        );
      }
    }, tags: ['P10', 'A3']);
    testWidgets('''Keep all data when deletion fails''', (tester) async {
      var success = true;
      try {
        await beforeEach('''Keep all data when deletion fails''', ['P11', 'A5']);
        await bddSetUp(tester);
        await entryHasSavedAudioAndANonemptyTranscript(tester, 'entry-1');
        await theNextDataDeletionWillFail(tester);
        await iOpenMyProfile(tester);
        await iSelect(tester, 'Delete all my data');
        await iSelect(tester, 'Delete everything');
        await isDisplayed(tester, 'Data not deleted');
        await existingEntriesAreUnchanged(tester);
        await exactlyOneCompletedProfileIsSavedWithLanguageAndLevel(tester, 'English', 'Intermediate');
      } catch (_) {
        success = false;
        rethrow;
      } finally {
        await afterEach(
          '''Keep all data when deletion fails''',
          success,
          ['P11', 'A5'],
        );
      }
    }, tags: ['P11', 'A5']);
  });
}
