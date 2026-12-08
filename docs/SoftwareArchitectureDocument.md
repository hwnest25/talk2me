# Talk2Me: Software Architecture Document

This document follows the RUP outline for a Software Architecture Document. Sections that do not apply to Talk2Me say so.

## 1. Introduction

### 1.1 Purpose

This document gives an overview of Talk2Me's architecture from several views: use cases, logical structure, deployment and data. It also records the main decisions behind them.

### 1.2 Scope

It covers the Flutter app and the small FastAPI backend for the December scope: [UC-O01](use_cases/UC-O01_SetUpLearnerProfile.md), [UC-J01](use_cases/UC-J01_RecordSpokenJournalEntry.md), [UC-F01](use_cases/UC-F01_ReceiveLanguageFeedback.md), [UC-P01](use_cases/UC-P01_ViewEntryHistory.md) and [UC-P02](use_cases/UC-P02_ManageLearnerProfile.md). The requirements are in the [SRS](SoftwareRequirementSpecification.md).

### 1.3 Terms

- **SAD:** Software Architecture Document
- **MVC:** Model–View–Controller
- **MVVM:** Model–View–ViewModel
- **CRUD:** Create, Read, Update, Delete
- **PaaS:** platform as a service

### 1.4 References

[SRS](SoftwareRequirementSpecification.md) · [Repository](https://github.com/hwnest25/talk2me) · [Blog](https://talk2me4.wordpress.com) · [Flutter app architecture guide](https://docs.flutter.dev/app-architecture/guide) · [drift](https://drift.simonbinder.eu/) · [FastAPI](https://fastapi.tiangolo.com/) · [RUP SAD template](http://sce.uhcl.edu/helm/RationalUnifiedProcess/wordtmpl/DOT/a_and_d/rup_sad.dot)

### 1.5 Overview

Section 2 explains MVC and section 3 how our tools implement it. Section 4 covers the use-case view, section 5 the logical view, section 7 deployment, section 8 the code layout and section 9 the data model. Sections 6, 10 and 11 are short because they do not apply to Talk2Me yet.

## 2. Architectural Representation: Model–View–Controller

MVC splits an interactive application into three parts:

| Part | Responsibility | Must not |
| --- | --- | --- |
| **Model** | Data, business rules and access to storage or external services. | Know about screens. |
| **View** | Shows model data and takes user input. | Contain business rules or storage logic. |
| **Controller** | Receives user events, calls the model and decides what the view shows next. | Draw the interface or talk to storage directly. |

Each part can change and be tested on its own. A redesigned screen does not affect storage, and a new database does not affect screens.

Flutter's architecture guide recommends MVVM, a close variant of MVC. A *view model* takes the controller's role: it receives events from the view, calls the model and holds the state. The difference is that the view watches the view model and rebuilds itself when notified, instead of the controller pushing updates to the view. In this document we treat MVVM as MVC:

| MVC | Talk2Me (Flutter MVVM) |
| --- | --- |
| View | Flutter widgets (screens) |
| Controller | View models that extend `ChangeNotifier` |
| Model | Repositories, services and the drift database |

The architecture is shown as a package diagram (below), an MVC diagram (5.1), a class diagram (5.2), a UML deployment diagram (7) and a database model (9).

![Architectural overview](architecture/architecture_overview.png)

## 3. Architectural Goals, Constraints and Our MVC Tools

### 3.1 Goals and constraints

- **Privacy:** audio never leaves the phone (SRS 3.6.1). Only the transcript and a short profile summary are sent for feedback.
- **The phone holds the data:** the profile, entries and history live in SQLite on the phone, and the backend keeps no state (SRS 3.6.3).
- **Works offline:** recording, transcription and saving need no network (SRS 3.3.1).
- **Cross-platform:** one Flutter code base for iOS 15.6 or later and Android 10 or later (SRS 3.6.2).
- **Testability:** the layers are separate, so the acceptance tests can replace the microphone, the speech model and the backend with fakes and check the database directly.

### 3.2 Mobile app: Flutter with MVVM

Flutter is a UI toolkit and not an MVC framework, so the pattern comes from how we organise the code:

- `lib/ui/<feature>/*_screen.dart` (**View**): the screens, which show the view model's state and pass on what the learner does.
- `lib/ui/<feature>/*_view_model.dart` (**Controller**): one view model per screen, extending `ChangeNotifier` and calling `notifyListeners()` after each change.
- `lib/data/repositories` (**Model**): one repository per kind of data, which reads and writes the database.
- `lib/data/services` (**Model**): one class per outside resource: the audio recorder, on-device Whisper and the feedback API.
- `lib/data/database.dart` (**Model**): the drift tables. drift generates the data classes (`LearnerProfile`, `JournalEntry` and so on) that all layers share.

The features are `onboarding`, `journal`, `feedback`, `history` and `profile`. This layout is simpler than the one we planned in November, which had separate `widgets` and `view_models` folders and hand-written data classes in `lib/domain`.

### 3.3 Backend: FastAPI

FastAPI is not an MVC framework either. The backend is a small layer with no state and one endpoint, `POST /feedback`. In MVC terms, the route function is the controller, the Pydantic request and response schemas are the model, and the JSON response is the view returned to the app.

| | Shape |
| --- | --- |
| Request | `{transcript, target_language: "English" \| "German", level: "Beginner" \| "Intermediate" \| "Advanced" \| null, profile_summary}` |
| Response | `{grammar: [Suggestion], vocabulary: [Suggestion]}`, where each Suggestion is `{original, suggested, explanation, pattern}` |

`pattern` is a short label for the kind of mistake, for example "dative after mit". The app counts these in `learning_patterns`, and the five most frequent ones form the `profile_summary` of the next request. The backend asks Claude Sonnet 5.5 for JSON in this shape and answers with status 502 when the reply is unusable (UC-F01 A4). It stores nothing and never logs the transcript.

### 3.4 Does our framework generate CRUD?

Not in the way Rails or Django do: neither Flutter nor FastAPI creates screens, controllers and routes for a table.

The closest thing is **drift**, the SQLite library we use. We declare the tables as Dart classes, and drift's code generator (`build_runner`) produces typed row classes and the insert, select, update and delete functions for each table. The repositories use this generated code, for example to delete an entry together with its feedback (UC-P01) or to delete all data (UC-P02). Repositories, view models and screens are written by hand. The backend has no database, so it has no CRUD.

## 4. Use-Case View

![Overall use case diagram](diagrams/use_case_diagram.png)

Blue: delivered in December. Grey: later.

### 4.1 Use-case realisations

| Use case | View | Controller | Model |
| --- | --- | --- | --- |
| UC-O01 Set up a learner profile | `OnboardingScreen` | `OnboardingViewModel` | `ProfileRepository` |
| UC-J01 Record a spoken journal entry | `JournalScreen` | `RecordingViewModel` | `JournalRepository`, `AudioRecorderService`, `TranscriptionService` |
| UC-F01 Receive language feedback | `FeedbackScreen` | `FeedbackViewModel` | `FeedbackRepository` with `FeedbackApiClient`; `ProfileRepository` for the summary |
| UC-P01 View entry history | `EntryHistoryScreen`, `EntryDetailScreen` | `EntryHistoryViewModel` | `JournalRepository`; `AudioRecorderService` removes audio files |
| UC-P02 Manage learner profile | `ProfileScreen` | `ProfileViewModel` | `ProfileRepository`, `JournalRepository`; `AudioRecorderService` removes audio files |

All repositories read and write through `AppDatabase`.

## 5. Logical View

### 5.1 MVC high-level diagram

![MVC high-level diagram](architecture/mvc_high_level.png)

1. The learner taps or speaks, and the **View** passes the event to its view model.
2. The **Controller** (the view model) calls a repository or service.
3. The **Model** reads or writes SQLite, runs Whisper on the phone, or calls the backend, and returns data or an error.
4. The view model updates its state and calls `notifyListeners()`, and the screen rebuilds.

### 5.2 Class diagram with MVC sections

![Class diagram with MVC sections](architecture/class_diagram_mvc.png)

- **View (blue):** the screens, each holding one view model.
- **Controller (amber):** the view models, all extending `ChangeNotifier`.
- **Model (green):** repositories, services, the drift `AppDatabase` and the data classes it generates.

We redrew the diagram from the code in December. Compared with the November plan, it has three more screens and two more view models for history and profile, no separate `lib/domain` layer, and data classes that drift generates. Some view models also call services directly, for example `RecordingViewModel` calls `TranscriptionService`. A tool such as `dcdg` could generate a diagram from the code for comparison, but we have not tried that yet.

## 6. Process View

Not covered. Apart from Dart's asynchronous calls, Talk2Me has no concurrency worth describing.

## 7. Deployment View

![UML deployment diagram](architecture/deployment_diagram.png)

| Node | Deployed artifacts | Notes |
| --- | --- | --- |
| Learner's smartphone «device» | Talk2Me app, Whisper base model (`ggml-base-q5_1`), `talk2me.sqlite`, journal audio files | Works offline except for new feedback requests |
| Cloud host «device» | `talk2me_backend` (FastAPI on Uvicorn) | Railway or Render, not decided yet. No database, and no logging of audio or transcripts |
| Anthropic API «external» | Claude Messages API | Receives the transcript and profile summary from the backend only |

The backend is not deployed yet. During development it runs on the developer's Mac, and the app in the iOS Simulator reaches it over plain HTTP. Once it is deployed, both connections will use HTTPS.

## 8. Implementation View

The code layout is described in section 3.2. The acceptance scenarios and their step definitions live next to the app code in `app/test`, and the backend is in `backend/main.py`.

## 9. Data View

![Local database model](architecture/database_model.png)

The SQLite schema, defined as drift tables in `app/lib/data/database.dart`:

| Table | Purpose | Rules |
| --- | --- | --- |
| `learner_profiles` | The one profile on the phone (UC-O01, changed in UC-P02) | `level` is NULL for **Not sure** |
| `journal_entries` | One row per saved recording (UC-J01, deleted in UC-P01) | `transcription_status` is pending or complete |
| `feedback_results` | One feedback result per entry (UC-F01) | `entry_id` is UNIQUE, so an entry has at most one result. The learning patterns are counted in the same transaction, so they cannot be counted twice |
| `suggestions` | The grammar and vocabulary items of a result | An empty list is valid (UC-F01 A5) |
| `learning_patterns` | The mistakes used to personalise later feedback | Counted up once per new result, and down again when its entry is deleted |

Writes that touch several tables run in one transaction: saving feedback with its pattern counts, deleting an entry, and deleting all data (SRS 3.3.2). The daily vocabulary list and streaks (later in Phase 1) are not modelled yet.

## 10. Size and Performance

Not covered here. The targets are in SRS 3.4, and we have not measured them yet.

## 11. Quality

Not covered here. See SRS sections 3.2 to 3.5.

## Diagram sources

Each diagram has a Graphviz source next to its export in [`architecture/`](architecture/). To regenerate one, run `dot -Tpng -Gdpi=150 <name>.dot -o <name>.png`.
