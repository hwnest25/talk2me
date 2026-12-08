# Talk2Me: Software Requirements Specification

## 1. Introduction

### 1.1 Purpose

This document sets out what Talk2Me should do: its scope, the user goals, the quality requirements and the constraints. The use cases linked in section 3.1 describe each flow in detail.

### 1.2 Scope

Talk2Me is an iOS and Android app that helps learners practise speaking. Each day they record a short journal entry of 30 seconds to two minutes. The app transcribes the audio on the phone and sends only the text and a short profile summary to get grammar and vocabulary feedback. Audio never leaves the phone.

Later versions add personalisation, vocabulary practice, speaking prompts and progress tracking. Professional topics, use in companies, pronunciation analysis and syncing between devices are further out.

### 1.3 Terms

- **SRS:** Software Requirements Specification
- **UC:** use case
- **STT:** speech-to-text
- **Phase 1 and Phase 2:** product releases. They are not the RUP phases (Inception, Elaboration, Construction, Transition) we use in YouTrack.

### 1.4 References

[Repository](https://github.com/hwnest25/talk2me) · [Blog](https://talk2me4.wordpress.com) · [Whisper](https://github.com/openai/whisper) · [Claude documentation](https://docs.anthropic.com)

### 1.5 Overview

Section 2 describes the product and the technology. Section 3 lists the requirements, and section 4 records our decisions and open questions.

## 2. Overall Description

### 2.1 Vision

Speaking practice should not depend on finding a tutor, and short, regular entries are easier to keep up. Over time, Talk2Me builds a learner profile on the phone from recurring mistakes, vocabulary gaps, fluency and past sessions, and uses it to make feedback more personal.

### 2.2 Use Case Diagram

![Overall use case diagram](diagrams/use_case_diagram.png)

Blue: delivered in December. Grey: later. Phase 2 features have their own box.

### 2.3 Technology Stack

| Component | Choice |
| --- | --- |
| Mobile app | Flutter and Dart |
| Transcription | Whisper base, quantised (`ggml-base-q5_1`), running on the phone through `whisper_ggml` |
| Local data | SQLite through drift: profile, entries, feedback and learning patterns |
| Feedback | Anthropic Claude, called by our backend |
| Backend | Python and FastAPI, with no database |
| Hosting | Not decided yet: Railway or Render |
| Collaboration | YouTrack, GitHub and draw.io |

## 3. Specific Requirements

### 3.1 Functionality

| ID | User goal | Delivery | Use case |
| --- | --- | --- | --- |
| 3.1.1 | Set up a profile | December | [UC-O01](use_cases/UC-O01_SetUpLearnerProfile.md) |
| 3.1.2 | Record a spoken journal entry | December | [UC-J01](use_cases/UC-J01_RecordSpokenJournalEntry.md) |
| 3.1.3 | Transcribe the audio | December | Part of UC-J01 |
| 3.1.4 | Receive grammar feedback | December | [UC-F01](use_cases/UC-F01_ReceiveLanguageFeedback.md) |
| 3.1.5 | Receive vocabulary feedback | December | Part of UC-F01 |
| 3.1.6 | View entry history | December | [UC-P01](use_cases/UC-P01_ViewEntryHistory.md) |
| 3.1.7 | View, change or delete the learner profile | December | [UC-P02](use_cases/UC-P02_ManageLearnerProfile.md) |
| 3.1.8 | Review a daily vocabulary list based on the learner's mistakes and level | Phase 1, later | |
| 3.1.9 | View the entry streak | Phase 1, later | |
| 3.1.10 | Pick a speaking prompt at the start of a session | Phase 1, later | |
| 3.1.11 | Select the target language | December | UC-O01 at setup, UC-P02 afterwards |
| 3.1.12 | Sync the profile across devices | Phase 2 | |
| 3.1.13 | Set learning goals | Phase 2 | |
| 3.1.14 | Choose how detailed feedback is | Phase 2 | |
| 3.1.15 | Receive pronunciation feedback | Phase 2 | |

Each detailed use case has a mockup, an activity diagram and a link to its Gherkin scenarios.

### 3.2 Usability

- **3.2.1:** A new learner can finish setup and a first recording within two minutes of installing the app, without creating an account.
- **3.2.2:** Feedback is explained in plain language, and grammar corrections are shown next to the original wording.
- **3.2.3:** A recording must be at least 30 seconds long. Short entries should feel easy to do.

### 3.3 Reliability

- **3.3.1:** Recording, transcription and saving work offline. Losing the connection during a feedback request must not crash the app or lose data.
- **3.3.2:** Entries, the profile and the learning history survive crashes and the app being closed. Changes that touch several tables use one SQLite transaction. We still need to test how far recovery goes.

### 3.4 Performance

- **3.4.1:** Transcribe a two-minute recording within 10 seconds on a phone from 2022 or later.
- **3.4.2:** Show feedback within 8 seconds of sending the transcript on a normal connection.
- **3.4.3:** The app and the speech model together take up at most 200 MB in Phase 1.

We set these targets early in the project and have not measured them yet.

### 3.5 Supportability

- **3.5.1:** Follow the Dart style guide and PEP 8, and name things after the domain.
- **3.5.2:** Test recording, transcription and feedback on their own, and test profile updates together with the database. The acceptance scenarios run as Flutter widget tests.
- **3.5.3:** Keep code and documentation in GitHub with meaningful commit messages. Each topic has one document that is the reference for it.

### 3.6 Design Constraints

- **3.6.1:** Audio never leaves the phone. A cloud STT option would need the learner to opt in and its own review of the scope.
- **3.6.2:** Flutter app for iOS 15.6 or later (required by `whisper_ggml`) and Android 10 or later.
- **3.6.3:** The phone holds the reference copy of the profile. The backend keeps no state where possible. Optional sync through a server comes later.

### 3.7 User Help

In Phase 1, the setup screens explain themselves. An in-app help section is planned for Phase 2.

### 3.8 Components

We do not plan to buy any components. Whisper is open source, and Claude is paid per use.

### 3.9 Interfaces

- **3.9.1 User interface:** setup (language, level, privacy notice); recording (prompt, record button, streak); feedback (grammar, vocabulary, register, fluency); entry history; profile; daily vocabulary; settings (language, notifications). The December version has setup, recording, feedback, history and profile, without prompts, streaks, register or fluency.
- **3.9.2 Hardware:** the microphone, and storage for the database, the audio and the speech model.
- **3.9.3 Software:** Whisper turns local audio into text. Claude receives the transcript and profile summary and returns feedback as JSON.
- **3.9.4 Communication:** HTTPS for calls to the backend, with no audio sent. During development, the app in the iOS Simulator reaches the backend on the same Mac over plain HTTP. This changes once the backend is deployed.

### 3.10 Licensing

Not decided yet.

### 3.11 Privacy and Notices

Audio stays on the phone. Our backend uses a submitted transcript only to request feedback, and it does not log or keep it. The privacy notice during setup explains this and asks learners not to include sensitive personal information. Before we deploy, we need to check Anthropic's retention settings.

Learners can delete all their data at any time ([UC-P02](use_cases/UC-P02_ManageLearnerProfile.md), A3). GDPR compliance is a requirement, but we have not checked it yet.

### 3.12 Standards

The Dart style guide, PEP 8, UML 2, and the GDPR rules on handling and deleting personal data.

## 4. Decisions and Open Items

Decided on 2 December 2026:

- We support English and German. The levels are Beginner, Intermediate, Advanced and Not sure.
- Learning goals stay in Phase 2, so setup does not ask for them.
- Recording stops automatically at two minutes (UC-J01), and feedback is only requested when the learner taps **Get feedback** (UC-F01).
- UC-F01 returns grammar and vocabulary as one result. Register and fluency scores are not part of the December scope.

Decided on 8 December 2026:

- We added UC-P01 View entry history and UC-P02 Manage learner profile to the December scope. Together, the five detailed use cases now cover create, read, update and delete.
- The use case diagram now marks exactly the December goals from section 3.1 in blue. Set up profile is now blue, and Register account, Log in and Select speaking prompt are now grey.

Still open:

- The overall diagram shows grammar and vocabulary feedback as two use cases, while UC-F01 combines them.
- Register account, Log in and the three administration use cases are in the diagram but not in section 3.1, because Talk2Me works without an account. We need to decide whether to keep them.
- We have not measured on-device performance, the app size or crash recovery, and we have not checked how long Anthropic keeps submitted text.
- Learning patterns are not stored per language. After a language change, feedback requests still include patterns from the old language (UC-P02).
- If an audio file cannot be removed after its entry is deleted, it stays on the phone. We need a way to clean up these files (UC-P01, UC-P02).
