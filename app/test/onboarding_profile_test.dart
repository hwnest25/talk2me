// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@Tags(['UC-O01'])
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import './hook/hooks.dart';
import './step/no_completed_local_learner_profile_exists.dart';
import './step/the_profile_form_is_open.dart';
import './step/local_profile_storage_is_available.dart';
import './step/i_choose_target_language_and_level.dart';
import './step/i_select.dart';
import './step/i_read_the_privacy_notice_and_select.dart';
import './step/exactly_one_completed_profile_is_saved_with_language_and_level.dart';
import './step/the_empty_journaling_screen_is_displayed.dart';
import './step/no_learner_data_has_been_transmitted.dart';
import './step/i_choose_level_without_a_target_language.dart';
import './step/the_target_language_field_shows_a_validation_error.dart';
import './step/the_level_remains_and_no_profile_has_been_saved.dart';
import './step/the_form_retains_language_and_level.dart';
import './step/the_next_profile_save_will_fail.dart';
import './step/is_displayed_and_setup_remains_incomplete.dart';
import './step/the_choices_are_retained_for_another_local_save_attempt.dart';
import './step/local_profile_storage_becomes_available.dart';
import './step/i_leave_setup.dart';
import './step/no_completed_local_profile_exists_and_existing_data_is_unchanged.dart';

void main() {
  setUpAll(() async {
    await Hooks.beforeAll();
  });
  tearDownAll(() async {
    await Hooks.afterAll();
  });

  group('''Set up a learner profile''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await noCompletedLocalLearnerProfileExists(tester);
      await theProfileFormIsOpen(tester);
    }

    Future<void> beforeEach(String title, [List<String>? tags]) async {
      await Hooks.beforeEach(title, tags);
    }

    Future<void> afterEach(String title, bool success,
        [List<String>? tags]) async {
      await Hooks.afterEach(title, success, tags);
    }

    testWidgets('''Save a valid initial profile''', (tester) async {
      var success = true;
      try {
        await beforeEach('''Save a valid initial profile''', ['O01', 'happy']);
        await bddSetUp(tester);
        await localProfileStorageIsAvailable(tester);
        await iChooseTargetLanguageAndLevel(tester, 'English', 'Intermediate');
        await iSelect(tester, 'Continue');
        await iReadThePrivacyNoticeAndSelect(tester, 'Finish setup');
        await exactlyOneCompletedProfileIsSavedWithLanguageAndLevel(
            tester, 'English', 'Intermediate');
        await theEmptyJournalingScreenIsDisplayed(tester);
        await noLearnerDataHasBeenTransmitted(tester);
      } catch (_) {
        success = false;
        rethrow;
      } finally {
        await afterEach(
          '''Save a valid initial profile''',
          success,
          ['O01', 'happy'],
        );
      }
    }, tags: ['O01', 'happy']);
    testWidgets('''Correct a missing target language before saving''',
        (tester) async {
      var success = true;
      try {
        await beforeEach('''Correct a missing target language before saving''',
            ['O02', 'A1']);
        await bddSetUp(tester);
        await localProfileStorageIsAvailable(tester);
        await iChooseLevelWithoutATargetLanguage(tester, 'Intermediate');
        await iSelect(tester, 'Continue');
        await theTargetLanguageFieldShowsAValidationError(tester);
        await theLevelRemainsAndNoProfileHasBeenSaved(tester, 'Intermediate');
        await iChooseTargetLanguageAndLevel(tester, 'English', 'Intermediate');
        await iSelect(tester, 'Continue');
        await iReadThePrivacyNoticeAndSelect(tester, 'Finish setup');
        await exactlyOneCompletedProfileIsSavedWithLanguageAndLevel(
            tester, 'English', 'Intermediate');
      } catch (_) {
        success = false;
        rethrow;
      } finally {
        await afterEach(
          '''Correct a missing target language before saving''',
          success,
          ['O02', 'A1'],
        );
      }
    }, tags: ['O02', 'A1']);
    testWidgets('''Change unsaved choices from the privacy notice''',
        (tester) async {
      var success = true;
      try {
        await beforeEach('''Change unsaved choices from the privacy notice''',
            ['O03', 'A3']);
        await bddSetUp(tester);
        await localProfileStorageIsAvailable(tester);
        await iChooseTargetLanguageAndLevel(tester, 'English', 'Beginner');
        await iSelect(tester, 'Continue');
        await iSelect(tester, 'Back');
        await theFormRetainsLanguageAndLevel(tester, 'English', 'Beginner');
        await iChooseTargetLanguageAndLevel(tester, 'English', 'Intermediate');
        await iSelect(tester, 'Continue');
        await iReadThePrivacyNoticeAndSelect(tester, 'Finish setup');
        await exactlyOneCompletedProfileIsSavedWithLanguageAndLevel(
            tester, 'English', 'Intermediate');
      } catch (_) {
        success = false;
        rethrow;
      } finally {
        await afterEach(
          '''Change unsaved choices from the privacy notice''',
          success,
          ['O03', 'A3'],
        );
      }
    }, tags: ['O03', 'A3']);
    testWidgets('''Retry a failed profile save''', (tester) async {
      var success = true;
      try {
        await beforeEach('''Retry a failed profile save''', ['O04', 'A5']);
        await bddSetUp(tester);
        await theNextProfileSaveWillFail(tester);
        await iChooseTargetLanguageAndLevel(tester, 'English', 'Intermediate');
        await iSelect(tester, 'Continue');
        await iReadThePrivacyNoticeAndSelect(tester, 'Finish setup');
        await isDisplayedAndSetupRemainsIncomplete(tester, 'Profile not saved');
        await theChoicesAreRetainedForAnotherLocalSaveAttempt(tester);
        await localProfileStorageBecomesAvailable(tester);
        await iSelect(tester, 'Try again');
        await exactlyOneCompletedProfileIsSavedWithLanguageAndLevel(
            tester, 'English', 'Intermediate');
        await noLearnerDataHasBeenTransmitted(tester);
      } catch (_) {
        success = false;
        rethrow;
      } finally {
        await afterEach(
          '''Retry a failed profile save''',
          success,
          ['O04', 'A5'],
        );
      }
    }, tags: ['O04', 'A5']);
    testWidgets('''Leave setup after a failed profile save''', (tester) async {
      var success = true;
      try {
        await beforeEach(
            '''Leave setup after a failed profile save''', ['O05', 'A5', 'A4']);
        await bddSetUp(tester);
        await theNextProfileSaveWillFail(tester);
        await iChooseTargetLanguageAndLevel(tester, 'English', 'Intermediate');
        await iSelect(tester, 'Continue');
        await iReadThePrivacyNoticeAndSelect(tester, 'Finish setup');
        await isDisplayedAndSetupRemainsIncomplete(tester, 'Profile not saved');
        await iLeaveSetup(tester);
        await noCompletedLocalProfileExistsAndExistingDataIsUnchanged(tester);
      } catch (_) {
        success = false;
        rethrow;
      } finally {
        await afterEach(
          '''Leave setup after a failed profile save''',
          success,
          ['O05', 'A5', 'A4'],
        );
      }
    }, tags: ['O05', 'A5', 'A4']);
  });
}
