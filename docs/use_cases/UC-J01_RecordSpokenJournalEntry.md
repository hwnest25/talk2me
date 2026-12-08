# UC-J01: Record a spoken journal entry

## 1. Use-Case Name

**Record a spoken journal entry.** The learner records one entry, and Talk2Me saves the audio and its transcript on the phone.

- **Actor and trigger:** a learner with a profile taps **Record**.
- **CRUD:** mainly Create (the entry). Read for playback. Update when the transcript is added to the entry. Deleting entries is [UC-P01](UC-P01_ViewEntryHistory.md). Editing a finished entry is not planned.
- **Includes:** Transcribe audio entry.
- **Traceability:** [SRS 3.1.2 and 3.1.3](../SoftwareRequirementSpecification.md#31-functionality).

## 2. Flow of Events

### 2.1 Basic Flow

1. The learner taps **Record** on the journal screen.
2. Talk2Me checks microphone access, the speech model and storage, then starts recording and shows a timer.
3. The learner speaks. The screen shows that recording is running.
4. After at least 30 seconds, the learner taps **Stop and save**. At two minutes, recording stops by itself.
5. Talk2Me saves the entry with its audio, date, length, language and the status "transcription pending".
6. Talk2Me transcribes the audio on the phone.
7. Talk2Me adds the transcript to the same entry and marks transcription as complete.
8. The learner can read the transcript and play the audio. Asking for feedback is a separate step ([UC-F01](UC-F01_ReceiveLanguageFeedback.md)). Nothing is sent anywhere in this use case.

### 2.2 Alternative Flows

| Flow | What happens |
| --- | --- |
| **A1:** Not ready | At step 2, Talk2Me explains what is missing: microphone permission, the speech model or storage space. It does not record. The learner fixes the problem and tries again, or leaves. |
| **A2:** Too short | Before 30 seconds, **Stop and save** is disabled and shows how many seconds are left. Recording continues, and the learner can still cancel. |
| **A3:** Cancel | Before step 5, **Cancel recording** asks for confirmation. **Keep recording** carries on; **Discard** throws away only this unfinished recording. |
| **A4:** Learner leaves | If the learner leaves Talk2Me while recording, recording stops. A recording of at least 30 seconds is saved and transcribed as usual (step 5). A shorter one is discarded, and Talk2Me explains why when the learner comes back. Existing entries are not touched. |
| **A5:** Saving fails | At step 5 or 7, Talk2Me shows the failure and no success message. It keeps the audio or transcript and offers **Try again**. A successful retry does not create a second entry. |
| **A6:** Transcription fails | If transcription fails or recognises no speech, the saved audio stays and the entry is marked as needing transcription. The learner can try again straight away, or later with **Transcribe again** on the journal screen. Feedback stays unavailable until there is a transcript. |

### 2.3 Activity Diagram and Scenarios

![Journal entry activity diagram](assets/UC-J01_activity.png)

The lanes show what the learner does, what the screen shows and what the app does on the phone. The diagram shows the main decisions. Leaving the app during a recording and transcribing again later are described in the table above.

The scenarios are in [record_journal_entry.feature](../../app/test/record_journal_entry.feature) (J01 to J10, see [scenario coverage](../acceptance-specifications/Scenario_Mapping.md)). They check that a retry is offered but do not follow every retry to the end.

[SVG](assets/UC-J01_activity.svg) · [draw.io source](assets/Talk2Me_Activity_Diagrams.drawio)

### 2.4 Mockup

![Journal recording mockup](assets/UC-J01_mockup.png)

[Editable SVG](assets/UC-J01_mockup.svg). The screen content is an example.

## 3. Special Requirements

- Recording, transcription and saving work offline once the speech model is on the phone. Audio stays on the phone, and this use case does not send the transcript either.
- An entry must be at least 30 seconds long. Recording stops automatically at two minutes (decided on 2 December).
- Target: transcribe a two-minute entry within 10 seconds on a phone from 2022 or later. We have not measured this yet.
- Save the audio before transcribing it. Use transactions, and test how the app recovers from crashes and full storage. Never change a transcript without telling the learner.
- Show recording, processing, saved and failed states clearly.
- Platform: Flutter on iOS 15.6 or later and Android 10 or later.

## 4. Preconditions

The learner has finished [UC-O01](UC-O01_SetUpLearnerProfile.md), so a profile and target language exist, and the journal is open. Internet and an account are not needed. Microphone, model and storage are checked during the flow (A1).

## 5. Postconditions

**Success:** one entry on the phone holds the audio, its details and the transcript. It can be played, and feedback can be requested for it. Nothing was sent.

**Failure or cancellation:** existing entries are unchanged. A confirmed cancel removes only the unfinished recording. If transcription fails, the saved audio stays and is marked as pending. Anything else that can be recovered is kept, and the app does not report success.

## 6. Extension Points

None. Transcription always runs after a successful save, and feedback is a separate goal.
