// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@Tags(['UC-J01'])
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import './hook/hooks.dart';
import './step/the_learner_has_completed_local_onboarding.dart';
import './step/the_journaling_screen_is_open.dart';
import './step/microphone_access_the_local_model_and_storage_are_ready.dart';
import './step/local_transcription_will_return.dart';
import './step/i_select.dart';
import './step/i_speak_for_seconds_and_select.dart';
import './step/exactly_one_local_entry_contains_the_audio_and_transcript.dart';
import './step/the_saved_transcript_and_audio_playback_are_available.dart';
import './step/feedback_can_be_requested_separately.dart';
import './step/no_audio_or_transcript_has_been_transmitted.dart';
import './step/microphone_permission_is_denied.dart';
import './step/the_local_model_and_storage_are_ready.dart';
import './step/the_microphone_permission_problem_is_explained.dart';
import './step/recording_has_not_started_and_no_completed_entry_has_been_created.dart';
import './step/the_next_audio_save_will_fail_with_the_recording_recoverable.dart';
import './step/a_local_save_error_is_displayed_without_a_success_confirmation.dart';
import './step/the_recoverable_recording_is_retained_and_a_local_save_retry_is_offered.dart';
import './step/existing_entries_are_unchanged.dart';
import './step/local_transcription_will_return_no_recognised_speech.dart';
import './step/the_saved_audio_remains_in_one_entry_marked_as_needing_transcription.dart';
import './step/a_transcription_problem_is_explained_with_retry_or_leave_options.dart';
import './step/feedback_is_unavailable_until_a_nonempty_transcript_exists.dart';
import './step/the_next_transcript_save_will_fail_with_the_transcript_recoverable.dart';
import './step/the_saved_audio_and_recoverable_transcript_are_retained_for_local_save_retry.dart';

void main() {
  setUpAll(() async {
    await Hooks.beforeAll();
  });
  tearDownAll(() async {
    await Hooks.afterAll();
  });

  group('''Record a spoken journal entry''', () {
    Future<void> bddSetUp(WidgetTester tester) async {
      await theLearnerHasCompletedLocalOnboarding(tester);
      await theJournalingScreenIsOpen(tester);
    }

    Future<void> beforeEach(String title, [List<String>? tags]) async {
      await Hooks.beforeEach(title, tags);
    }

    Future<void> afterEach(String title, bool success,
        [List<String>? tags]) async {
      await Hooks.afterEach(title, success, tags);
    }

    testWidgets('''Save a recording and its transcript locally''',
        (tester) async {
      var success = true;
      try {
        await beforeEach('''Save a recording and its transcript locally''',
            ['J01', 'happy']);
        await bddSetUp(tester);
        await microphoneAccessTheLocalModelAndStorageAreReady(tester);
        await localTranscriptionWillReturn(tester, 'Today I visited the park.');
        await iSelect(tester, 'Record');
        await iSpeakForSecondsAndSelect(tester, 45, 'Stop and save');
        await exactlyOneLocalEntryContainsTheAudioAndTranscript(
            tester, 'Today I visited the park.');
        await theSavedTranscriptAndAudioPlaybackAreAvailable(tester);
        await feedbackCanBeRequestedSeparately(tester);
        await noAudioOrTranscriptHasBeenTransmitted(tester);
      } catch (_) {
        success = false;
        rethrow;
      } finally {
        await afterEach(
          '''Save a recording and its transcript locally''',
          success,
          ['J01', 'happy'],
        );
      }
    }, tags: ['J01', 'happy']);
    testWidgets('''Explain denied microphone access''', (tester) async {
      var success = true;
      try {
        await beforeEach('''Explain denied microphone access''', ['J02', 'A1']);
        await bddSetUp(tester);
        await microphonePermissionIsDenied(tester);
        await theLocalModelAndStorageAreReady(tester);
        await iSelect(tester, 'Record');
        await theMicrophonePermissionProblemIsExplained(tester);
        await recordingHasNotStartedAndNoCompletedEntryHasBeenCreated(tester);
      } catch (_) {
        success = false;
        rethrow;
      } finally {
        await afterEach(
          '''Explain denied microphone access''',
          success,
          ['J02', 'A1'],
        );
      }
    }, tags: ['J02', 'A1']);
    testWidgets('''Report a failed audio save''', (tester) async {
      var success = true;
      try {
        await beforeEach('''Report a failed audio save''', ['J03', 'A5']);
        await bddSetUp(tester);
        await microphoneAccessTheLocalModelAndStorageAreReady(tester);
        await theNextAudioSaveWillFailWithTheRecordingRecoverable(tester);
        await iSelect(tester, 'Record');
        await iSpeakForSecondsAndSelect(tester, 45, 'Stop and save');
        await aLocalSaveErrorIsDisplayedWithoutASuccessConfirmation(tester);
        await theRecoverableRecordingIsRetainedAndALocalSaveRetryIsOffered(
            tester);
        await existingEntriesAreUnchanged(tester);
      } catch (_) {
        success = false;
        rethrow;
      } finally {
        await afterEach(
          '''Report a failed audio save''',
          success,
          ['J03', 'A5'],
        );
      }
    }, tags: ['J03', 'A5']);
    testWidgets('''Keep saved audio when transcription finds no speech''',
        (tester) async {
      var success = true;
      try {
        await beforeEach(
            '''Keep saved audio when transcription finds no speech''',
            ['J04', 'A6']);
        await bddSetUp(tester);
        await microphoneAccessTheLocalModelAndStorageAreReady(tester);
        await localTranscriptionWillReturnNoRecognisedSpeech(tester);
        await iSelect(tester, 'Record');
        await iSpeakForSecondsAndSelect(tester, 45, 'Stop and save');
        await theSavedAudioRemainsInOneEntryMarkedAsNeedingTranscription(
            tester);
        await aTranscriptionProblemIsExplainedWithRetryOrLeaveOptions(tester);
        await feedbackIsUnavailableUntilANonemptyTranscriptExists(tester);
      } catch (_) {
        success = false;
        rethrow;
      } finally {
        await afterEach(
          '''Keep saved audio when transcription finds no speech''',
          success,
          ['J04', 'A6'],
        );
      }
    }, tags: ['J04', 'A6']);
    testWidgets('''Report a failed transcript save''', (tester) async {
      var success = true;
      try {
        await beforeEach('''Report a failed transcript save''', ['J05', 'A5']);
        await bddSetUp(tester);
        await microphoneAccessTheLocalModelAndStorageAreReady(tester);
        await localTranscriptionWillReturn(tester, 'Today I visited the park.');
        await theNextTranscriptSaveWillFailWithTheTranscriptRecoverable(tester);
        await iSelect(tester, 'Record');
        await iSpeakForSecondsAndSelect(tester, 45, 'Stop and save');
        await aLocalSaveErrorIsDisplayedWithoutASuccessConfirmation(tester);
        await theSavedAudioAndRecoverableTranscriptAreRetainedForLocalSaveRetry(
            tester);
        await existingEntriesAreUnchanged(tester);
      } catch (_) {
        success = false;
        rethrow;
      } finally {
        await afterEach(
          '''Report a failed transcript save''',
          success,
          ['J05', 'A5'],
        );
      }
    }, tags: ['J05', 'A5']);
  });
}
