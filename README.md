# Talk2Me

A mobile spoken-language journal: record an entry, transcribe it on-device, and request grammar and vocabulary feedback. Audio stays on the device; feedback uses the transcript and a compact learner-profile summary.

**Team:** Hope — development, process and design; Rodrigo — development, testing and user research.

[Blog](https://talk2me4.wordpress.com) · [YouTrack](https://talk2me.youtrack.cloud)

## Current status

Construction. The December scope (UC-O01, UC-J01, UC-F01) is implemented: a Flutter app in [app/](app) and a FastAPI backend in [backend/](backend). The 16 acceptance scenarios run as Flutter widget tests.

## Start reading

- [Software Requirements Specification](docs/SoftwareRequirementSpecification.md): scope, constraints and open decisions.
- [Software Architecture Document](docs/SoftwareArchitectureDocument.md): planned MVC structure, deployment and database model.
- [UC-O01 — Set up a learner profile](docs/use_cases/UC-O01_SetUpLearnerProfile.md).
- [UC-J01 — Record a spoken journal entry](docs/use_cases/UC-J01_RecordSpokenJournalEntry.md).
- [UC-F01 — Receive language feedback](docs/use_cases/UC-F01_ReceiveLanguageFeedback.md).
- [Scenario coverage](docs/acceptance-specifications/Scenario_Mapping.md) and [step-definition guide](docs/acceptance-specifications/Step_Inventory.md).

Each use case includes its mockup, activity diagram and link to the Gherkin source. Editable diagrams are beside their exports.

## Stack

Flutter/Dart mobile app, on-device Whisper (`whisper_ggml`), SQLite (drift), and a Python/FastAPI backend calling Anthropic Claude. Hosting remains undecided.

## Run it

**Backend** (Python 3.10+). Set your own Anthropic API key in the terminal; never commit it.

```bash
cd backend
python3 -m venv .venv && source .venv/bin/activate
pip install -r requirements.txt
pytest
export ANTHROPIC_API_KEY=...
uvicorn main:app --host 127.0.0.1 --port 8000
```

**App** (Flutter, iOS Simulator). The Whisper model is not in Git; download it once:

```bash
cd app
curl -L -o assets/ggml-base-q5_1.bin https://huggingface.co/ggerganov/whisper.cpp/resolve/main/ggml-base-q5_1.bin
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter test
flutter run
```

**Scenario mapping:** `npm ci && npm run check` from the repository root.

![Overall use case diagram](docs/diagrams/use_case_diagram.png)
