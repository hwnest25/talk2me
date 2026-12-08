# UC-F01: Receive language feedback

## 1. Use-Case Name

**Receive language feedback.** The learner gets grammar and vocabulary suggestions for one saved entry, or reads feedback that was saved earlier.

- **Actor and trigger:** the learner taps **Get feedback** for an entry, on the journal screen or in the history ([UC-P01](UC-P01_ViewEntryHistory.md)). Supporting actor: Anthropic's Claude, reached through our backend.
- **CRUD:** mainly Create (new feedback). Read for saved feedback (A1). Update: the learning patterns in the profile are counted once per new result. Feedback is deleted together with its entry in UC-P01.
- **Traceability:** [SRS 3.1.4 and 3.1.5](../SoftwareRequirementSpecification.md#31-functionality).

Grammar and vocabulary are one goal here because they come back as one result (decided on 2 December). The overall diagram still shows them as two use cases, which is an open item in the SRS. Pronunciation and settings are not part of this use case.

## 2. Flow of Events

### 2.1 Basic Flow

1. The learner taps **Get feedback** for an entry.
2. Talk2Me checks that the entry has a transcript and that a profile exists. In this flow the entry has no saved feedback yet.
3. Talk2Me shows that a request is running and blocks a second request for the same entry.
4. It sends only the transcript and a short profile summary to our backend over HTTPS. The backend asks Claude for grammar and vocabulary suggestions. Audio stays on the phone.
5. Talk2Me checks that the response has the expected structure. An empty grammar or vocabulary list is a valid answer.
6. It saves the feedback with the entry and counts its learning patterns once.
7. It shows each correction next to the original wording with a short explanation, followed by the vocabulary suggestions. An empty category says that no suggestions were returned.
8. The learner reads the result. The audio and transcript stay as they were.

### 2.2 Alternative Flows

| Flow | What happens |
| --- | --- |
| **A1:** Saved feedback | At step 2, Talk2Me loads the saved feedback and continues at step 7. No request is sent and the patterns are not counted again. |
| **A2:** No transcript | Talk2Me explains that transcription has to finish first and points back to [UC-J01](UC-J01_RecordSpokenJournalEntry.md). No request is sent. |
| **A3:** Offline | Talk2Me explains that new feedback needs internet and keeps the entry. The learner can try again or go back. Nothing is sent later in the background. |
| **A4:** Failed response | If the request fails, times out or returns something unusable at step 4 or 5, Talk2Me shows the problem and offers **Try again** or **Back to journal**. Only one result is accepted per entry. A late response must not replace it or end up on another entry. |
| **A5:** Empty suggestions | At step 5, an empty grammar or vocabulary list is accepted. Talk2Me does not invent corrections and does not claim the learner made no mistakes. |
| **A6:** Saving fails | At step 6, Talk2Me keeps the result in memory, marks it as not saved and offers **Save again** without a new request. The entry and profile are not touched. If the app closes before the save works, the learner has to request feedback again. |
| **A7:** Learner leaves | A request that is already running can finish and save to its own entry while the app is open. Otherwise the learner can request feedback again later. Leaving does not take back text that was already sent. |

### 2.3 Activity Diagram and Scenarios

![Language feedback activity diagram](assets/UC-F01_activity.png)

The diagram covers new feedback, saved feedback, offline use, unusable responses and a failed save. Retries and late responses are described in the table above.

The scenarios are in [receive_language_feedback.feature](../../app/test/receive_language_feedback.feature) (F01 to F06, see [scenario coverage](../acceptance-specifications/Scenario_Mapping.md)). They check that a retry is offered but do not follow every retry to the end.

[SVG](assets/UC-F01_activity.svg) · [draw.io source](assets/Talk2Me_Activity_Diagrams.drawio)

### 2.4 Mockup

![Language feedback mockup](assets/UC-F01_mockup.png)

[Editable SVG](assets/UC-F01_mockup.svg). The suggestions are examples. The mockup shows only grammar and vocabulary, because pronunciation, register and fluency scores are not part of the December scope.

## 3. Special Requirements

- Send the transcript and profile summary over an encrypted connection, and never audio. The backend must not log or keep the text. We still need to check how long Anthropic keeps it.
- Present suggestions as suggestions that can be wrong. Do not comment on pronunciation based on text.
- Target: show feedback within 8 seconds of sending the transcript on a normal connection. We have not measured this yet, and it is not a timeout. If a request takes longer, keep showing that it is running.
- Keep entries intact when something fails. Save the feedback and its pattern counts together, and never count them twice.

## 4. Preconditions

The learner has finished [UC-O01](UC-O01_SetUpLearnerProfile.md), has seen the privacy notice and has a saved entry with a transcript. Saved feedback can be read offline. No account is needed.

## 5. Postconditions

**Success:** the feedback is saved and shown, including empty categories. New feedback counts the learning patterns once, and the entry itself is unchanged.

**Failure or delay:** the entry and profile are unchanged. A failed or offline request is not shown as complete, and a result that arrived but was not saved is labelled as not saved. In A7 the request may still finish later.

## 6. Extension Points

None. Grammar and vocabulary are both part of one result, and feedback is separate from saving an entry.
