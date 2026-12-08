# UC-O01: Set up a learner profile

## 1. Use-Case Name

**Set up a learner profile.** A new learner picks a language and a level, reads how Talk2Me uses their data, and creates a profile on the phone.

- **Actor and trigger:** a new learner opens Talk2Me for the first time.
- **CRUD:** mainly Create (the profile). Read when a profile already exists (A6). Going back to change choices before saving is not an Update. Changing or deleting a saved profile is [UC-P02](UC-P02_ManageLearnerProfile.md).
- **Traceability:** [SRS 3.1.1](../SoftwareRequirementSpecification.md#31-functionality).

## 2. Flow of Events

### 2.1 Basic Flow

1. The learner opens Talk2Me.
2. Talk2Me checks whether a finished profile exists. If not, it shows the welcome screen with the profile form.
3. The learner picks English or German, and a level: Beginner, Intermediate, Advanced or Not sure.
4. The learner taps **Continue**.
5. Talk2Me checks that both choices are made.
6. Talk2Me shows the privacy notice. It explains that recordings stay on the phone, that feedback requests send the transcript and a short profile summary, and that our server does not keep them. It also asks learners not to include sensitive personal information.
7. The learner taps **Finish setup**. This confirms the choices and the notice. It does not request feedback or agree to anything else.
8. Talk2Me saves the profile, an empty learning history and the finished setup in one step. Tapping twice must not create two profiles.
9. Talk2Me opens the empty journal. Recording an entry is [UC-J01](UC-J01_RecordSpokenJournalEntry.md).

### 2.2 Alternative Flows

| Flow | What happens |
| --- | --- |
| **A1:** Missing choice | At step 5, Talk2Me marks the missing field and keeps the other choice. The learner fixes it from step 3 or leaves (A4). |
| **A2:** Level unknown | At step 3, **Not sure** saves the profile without a level. Talk2Me does not guess one. Continue at step 4. |
| **A3:** Change choices | On the notice, **Back** returns to the form with the current choices. Continue at step 3. |
| **A4:** Cancel or interrupt | If the learner leaves before the save finishes, setup stays incomplete and unsaved choices may be lost. On the next start, a profile that was already saved is used (A6); otherwise setup starts again. A half-saved profile is never treated as ready. |
| **A5:** Save fails | Talk2Me shows **Profile not saved**, keeps the choices and offers **Try again** (step 8). The learner can also leave (A4). Existing data is not touched. |
| **A6:** Existing profile | At step 2, Talk2Me loads the saved profile and opens the journal. Nothing is created or overwritten. |
| **A7:** Offline | Setup works without internet. It needs no account, no download and no feedback service. |

### 2.3 Activity Diagram and Scenarios

![Profile setup activity diagram](assets/UC-O01_activity.png)

The three lanes show what the learner does, what the screen shows and what the app does in the background. The diagram covers the form check, going back from the notice, and retrying or leaving after a failed save. The other alternatives are in the table above.

The scenarios are in [onboarding_profile.feature](../../app/test/onboarding_profile.feature) and run as widget tests. [Scenario coverage](../acceptance-specifications/Scenario_Mapping.md) shows which path each one follows (O01 to O05).

[SVG](assets/UC-O01_activity.svg) · [draw.io source](assets/Talk2Me_Activity_Diagrams.drawio)

### 2.4 Mockup

![Profile setup mockup](assets/UC-O01_mockup.png)

[Editable SVG](assets/UC-O01_mockup.svg). English and Intermediate are example choices.

## 3. Special Requirements

- Save the profile and the finished setup in one transaction.
- Send no learner data and do not ask for microphone access during setup.
- Do not invent scores or history.
- SRS 3.2.1 asks for setup plus a first recording within two minutes. We have not measured this yet.
- Learning goals are not part of setup. They moved to Phase 2 (SRS section 4).
- We still need to check how long Anthropic keeps submitted text.

## 4. Preconditions

Talk2Me is installed on a supported phone. Internet, an account, microphone access and the speech model are not needed. A storage failure is handled in A5.

## 5. Postconditions

**Success:** one finished profile exists on the phone with the chosen language and level and an empty history, and the journal is open. In A6 the existing profile is used unchanged. No entry or feedback is created and nothing is sent.

**Failure or cancellation:** no unsaved profile is marked as finished, and existing data is unchanged. A profile that was saved before an interruption is used next time.

## 6. Extension Points

None. Recording, changing the profile, registration and learning goals are separate goals.
