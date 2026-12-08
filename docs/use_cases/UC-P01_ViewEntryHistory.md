# UC-P01: View entry history

## 1. Use-Case Name

**View entry history.** The learner browses saved entries, opens one again, or deletes one together with everything that belongs to it.

- **Actor and trigger:** a learner with a profile taps the **History** icon on the journal screen.
- **CRUD:** mainly Read (the entries and whether they have feedback). Delete in A2: the entry, its transcript, its feedback and its audio. Editing an entry is not planned.
- **Traceability:** [SRS 3.1.6](../SoftwareRequirementSpecification.md#31-functionality). Deleting entries also supports the data deletion requirement in [SRS 3.11](../SoftwareRequirementSpecification.md#311-privacy-and-notices).

## 2. Flow of Events

### 2.1 Basic Flow

1. The learner taps **History** on the journal screen.
2. Talk2Me lists all entries, newest first. Each row shows the date, length, language, the start of the transcript and whether feedback is saved.
3. The learner opens an entry.
4. Talk2Me shows the full transcript with **Play**, and **View feedback** or **Get feedback**.
5. The learner reads the transcript or plays the audio. The feedback button opens [UC-F01](UC-F01_ReceiveLanguageFeedback.md) for this entry.
6. The learner goes back to the list or the journal. Nothing is sent in this use case.

### 2.2 Alternative Flows

| Flow | What happens |
| --- | --- |
| **A1:** No entries | At step 2, Talk2Me says there are no entries yet and points to recording. |
| **A2:** Delete entry | At step 4, **Delete entry** asks for confirmation and says that this cannot be undone. **Delete** removes the entry, its transcript, its feedback and the pattern counts that feedback added, all in one transaction. Then it removes the audio file. The list updates, and the journal shows the next newest entry. |
| **A3:** Keep entry | In A2, **Keep entry** closes the question. Nothing changes. |
| **A4:** Delete fails | In A2, if the transaction fails, Talk2Me shows **Entry not deleted** and keeps everything as it was. The learner can try again or leave. |
| **A5:** Needs transcription | An entry whose transcription failed ([UC-J01](UC-J01_RecordSpokenJournalEntry.md) A6) is marked **Needs transcription**. It can be played and deleted, but feedback is not available for it. |
| **A6:** Offline | Everything works offline. Only new feedback from step 5 needs internet (UC-F01 A3). |

### 2.3 Activity Diagram and Scenarios

![Entry history activity diagram](assets/UC-P01_activity.png)

The lanes show what the learner does, what the screen shows and what the app does on the phone. The diagram covers browsing, the empty history, opening feedback, and deleting with its keep and failure branches.

The scenarios are in [view_entry_history.feature](../../app/test/view_entry_history.feature) (P01 to P05, see [scenario coverage](../acceptance-specifications/Scenario_Mapping.md)).

[SVG](assets/UC-P01_activity.svg) · [draw.io source](assets/Talk2Me_Activity_Diagrams.drawio)

### 2.4 Mockup

![Entry history mockup](assets/UC-P01_mockup.png)

[Editable SVG](assets/UC-P01_mockup.svg). The entries and dates are examples.

## 3. Special Requirements

- Entries, transcripts and feedback stay on the phone. This use case sends nothing.
- Delete the database rows in one transaction first and the audio file afterwards, so a failed delete never leaves an entry without its audio. If the audio file cannot be removed once the rows are gone, the app logs it. Cleaning up these files is an open item in the SRS.
- Subtract the deleted feedback's patterns, so the profile summary only reflects the remaining entries.
- History and profile are unavailable while a recording is being saved or transcribed.

## 4. Preconditions

The learner has finished [UC-O01](UC-O01_SetUpLearnerProfile.md), and no recording is being saved or transcribed. Internet and an account are not needed.

## 5. Postconditions

**Success:** reading and playing change nothing. After a confirmed delete (A2), the entry, its feedback, its pattern counts and its audio are gone, and the other entries are unchanged.

**Failure or cancellation:** everything stays as it was.

## 6. Extension Points

Feedback for the opened entry at step 5: [UC-F01](UC-F01_ReceiveLanguageFeedback.md).
