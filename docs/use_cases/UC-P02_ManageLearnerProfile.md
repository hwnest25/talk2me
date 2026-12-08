# UC-P02: Manage learner profile

## 1. Use-Case Name

**Manage learner profile.** The learner sees the saved profile and what feedback requests send, changes the language or level, or deletes all their data.

- **Actor and trigger:** a learner with a profile taps the **Profile** icon on the journal screen.
- **CRUD:** mainly Read (the profile, the number of entries and the learning patterns). Update for language and level. Delete for the profile and all data (A3).
- **Traceability:** [SRS 3.1.7](../SoftwareRequirementSpecification.md#31-functionality), and 3.1.11 for changing the language after setup. A3 covers the data deletion requirement in [SRS 3.11](../SoftwareRequirementSpecification.md#311-privacy-and-notices).

## 2. Flow of Events

### 2.1 Basic Flow

1. The learner taps **Profile** on the journal screen.
2. Talk2Me shows the language, level, number of entries and the date of setup.
3. Talk2Me lists the learning patterns that feedback requests include, up to five. If there are none yet, it says so.
4. The learner taps **Edit profile**.
5. Talk2Me shows the languages and levels with the saved ones selected. If the learner picks another language, Talk2Me explains that existing entries keep their language.
6. The learner changes the language, the level or both, and taps **Save changes**.
7. Talk2Me updates the profile.
8. Talk2Me shows the updated profile. New recordings use the new language. Existing entries, feedback and patterns stay as they are.

### 2.2 Alternative Flows

| Flow | What happens |
| --- | --- |
| **A1:** Cancel editing | At step 6, **Cancel** throws away the unsaved choices. The profile does not change. |
| **A2:** Saving fails | At step 7, Talk2Me shows **Changes not saved**, keeps the choices and offers **Try again** or **Cancel**. The saved profile does not change. |
| **A3:** Delete all data | At step 2, **Delete all my data** asks for confirmation and says that this cannot be undone. **Delete everything** removes the profile, entries, transcripts, feedback and learning patterns in one transaction, then the audio files, and opens setup ([UC-O01](UC-O01_SetUpLearnerProfile.md)). |
| **A4:** Keep data | In A3, **Cancel** closes the question. Nothing changes. |
| **A5:** Delete fails | In A3, if the transaction fails, Talk2Me shows **Data not deleted** and keeps everything. The learner can try again or leave. |
| **A6:** Offline | Everything works offline. Nothing is sent. |

### 2.3 Activity Diagram and Scenarios

![Profile activity diagram](assets/UC-P02_activity.png)

The lanes show what the learner does, what the screen shows and what the app does on the phone. The diagram covers viewing, editing with its cancel and failure branches, and deleting all data.

The scenarios are in [manage_learner_profile.feature](../../app/test/manage_learner_profile.feature) (P06 to P11, see [scenario coverage](../acceptance-specifications/Scenario_Mapping.md)).

[SVG](assets/UC-P02_activity.svg) · [draw.io source](assets/Talk2Me_Activity_Diagrams.drawio)

### 2.4 Mockup

![Profile mockup](assets/UC-P02_mockup.png)

[Editable SVG](assets/UC-P02_mockup.svg). The profile values and patterns are examples.

## 3. Special Requirements

- Show the same patterns that feedback requests send, so learners can see what leaves the phone besides the transcript.
- Only English and German and the four levels can be saved. **Not sure** saves no level, as in UC-O01 A2.
- A3 meets the SRS requirement for deleting all data on the phone, and our backend keeps nothing. We still need to check how long Anthropic keeps submitted text, so we do not claim GDPR compliance yet.
- Learning patterns are not stored per language. After a language change, feedback requests still include patterns from entries in the old language. Fixing this needs a language column in the learning patterns table, which is an open item in the SRS.
- History and profile are unavailable while a recording is being saved or transcribed.

## 4. Preconditions

The learner has finished [UC-O01](UC-O01_SetUpLearnerProfile.md), and no recording is being saved or transcribed.

## 5. Postconditions

**Success:** one profile exists with the chosen language and level, and entries, feedback and patterns are unchanged. After A3, no profile, entry, feedback, pattern or audio file is left, and setup is shown.

**Failure or cancellation:** the profile and all data are unchanged.

## 6. Extension Points

None. Setting up again after deleting everything is UC-O01, as for a new learner.
