# Scenario coverage

Each of the 32 scenarios follows one path through a use case. They all run as Flutter widget tests (see the [step definitions guide](Step_Inventory.md)), and their tags match the notes on the activity diagrams.

| Use case | Scenarios | ID | Path | Expected outcome |
| --- | --- | --- | --- | --- |
| [UC-O01](../use_cases/UC-O01_SetUpLearnerProfile.md) | [onboarding_profile.feature](../../app/test/onboarding_profile.feature) | O01 | Basic | One profile is saved and the journal opens. |
|  |  | O02 | A1, then basic | A missing language is corrected and the level choice is kept. |
|  |  | O03 | A3, then basic | The learner goes back from the notice and changes the choices before saving. |
|  |  | O04 | A5, then basic | A failed save is retried and creates exactly one profile. |
|  |  | O05 | A5, then A4 | The learner leaves after a failed save, and no profile exists. |
| [UC-J01](../use_cases/UC-J01_RecordSpokenJournalEntry.md) | [record_journal_entry.feature](../../app/test/record_journal_entry.feature) | J01 | Basic | Audio and transcript are saved on the phone, and neither is sent. |
|  |  | J02 | A1 | Denied microphone access is explained, and nothing is recorded. |
|  |  | J03 | A5, saving audio | The audio is kept and a retry is offered. |
|  |  | J04 | A6 | No speech is recognised, and the saved audio is kept. |
|  |  | J05 | A5, saving the transcript | Audio and transcript are kept and a retry is offered. |
|  |  | J06 | A4, at least 30 seconds | The learner leaves the app, and the recording is saved and transcribed as usual. |
|  |  | J07 | A4, under 30 seconds | The learner leaves the app, and the recording is discarded with an explanation. |
|  |  | J08 | A6, after reopening | **Transcribe again** adds the transcript to the saved entry. |
|  |  | J09 | A2 | **Stop and save** stays disabled before 30 seconds and shows the time left. |
|  |  | J10 | Basic, step 4 | Recording stops by itself at two minutes and the entry is saved. |
| [UC-F01](../use_cases/UC-F01_ReceiveLanguageFeedback.md) | [receive_language_feedback.feature](../../app/test/receive_language_feedback.feature) | F01 | Basic | Feedback is saved and the learning patterns are counted once. |
|  |  | F02 | A1 | Saved feedback is shown offline without a new request. |
|  |  | F03 | A3 | New feedback is not requested while offline. |
|  |  | F04 | A4 | An unusable response is rejected and the profile is not updated. |
|  |  | F05 | A5, then basic | Empty suggestion lists are accepted. |
|  |  | F06 | A6 | Feedback that could not be saved is marked as not saved. |
| [UC-P01](../use_cases/UC-P01_ViewEntryHistory.md) | [view_entry_history.feature](../../app/test/view_entry_history.feature) | P01 | Basic | Entries are listed newest first with their feedback status, and one can be opened. |
|  |  | P02 | A1 | An empty history is explained. |
|  |  | P03 | A2 | An entry is deleted with its feedback, pattern counts and audio. |
|  |  | P04 | A2, then A3 | Nothing changes when the learner keeps the entry. |
|  |  | P05 | A2, then A4 | Nothing changes after a failed delete, and the retry works. |
| [UC-P02](../use_cases/UC-P02_ManageLearnerProfile.md) | [manage_learner_profile.feature](../../app/test/manage_learner_profile.feature) | P06 | Basic, steps 1 to 3 | The profile and the patterns sent with feedback are shown. |
|  |  | P07 | Basic | Language and level change, and new entries use the new language. |
|  |  | P08 | A1 | Unsaved changes are thrown away. |
|  |  | P09 | A2, then basic | A failed update is retried and changes the one profile. |
|  |  | P10 | A3 | All data is deleted and setup opens. |
|  |  | P11 | A3, then A5 | Nothing changes when deleting all data fails. |

## What the scenarios do not cover

The activity diagrams show the main paths. The onboarding diagram draws its retry loop. For recording, feedback, history and profile, the scenarios check that a retry is offered but do not follow every retry to the end. Crashes during a recording and late feedback responses are described in the use cases but not tested yet.

English, Intermediate, a 45-second recording and `entry-1` are example data. In the tests, transcripts and feedback are fixed example values instead of real output from Whisper or Claude.

`npm run check` uses [scenario-map.json](scenario-map.json) to confirm that every scenario is mapped to a use case path. This page is the readable version of that file.
