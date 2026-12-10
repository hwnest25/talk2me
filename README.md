# Talk2Me

A mobile spoken-language journal: record an entry, transcribe it on-device, and request grammar and vocabulary feedback. Audio stays on the device; feedback uses the transcript and a compact learner-profile summary.

**Team:** Hope (development, process and design) and Rodrigo (development, testing and user research).

[Blog](https://talk2me4.wordpress.com) · [YouTrack](https://talk2me.youtrack.cloud) · [Midterm Handout](docs/talk2me_handout.html) · [Midterm Handout PDF](docs/Talk2Me_Midterm%20Handout_NeSt25.pdf)

## Current status

We are in the Construction phase. The December scope (UC-O01, UC-J01, UC-F01, UC-P01 and UC-P02) is built: a Flutter app in [app/](app) and a FastAPI backend in [backend/](backend). All 32 acceptance scenarios run as Flutter widget tests.

## Start reading

- [Software Requirements Specification](docs/SoftwareRequirementSpecification.md): scope, constraints and open decisions.
- [Software Architecture Document](docs/SoftwareArchitectureDocument.md): MVC structure, deployment and database model.
- [UC-O01: Set up a learner profile](docs/use_cases/UC-O01_SetUpLearnerProfile.md).
- [UC-J01: Record a spoken journal entry](docs/use_cases/UC-J01_RecordSpokenJournalEntry.md).
- [UC-F01: Receive language feedback](docs/use_cases/UC-F01_ReceiveLanguageFeedback.md).
- [UC-P01: View entry history](docs/use_cases/UC-P01_ViewEntryHistory.md).
- [UC-P02: Manage learner profile](docs/use_cases/UC-P02_ManageLearnerProfile.md).
- [Scenario coverage](docs/acceptance-specifications/Scenario_Mapping.md) and [step definitions guide](docs/acceptance-specifications/Step_Inventory.md).

Each use case has a mockup, an activity diagram and a link to its Gherkin scenarios. Editable diagram sources sit next to their exports.

## Project tracking

Issues, sprints, and time tracking are in [YouTrack](https://talk2me.youtrack.cloud). Each issue ID follows the pattern `talk2me-N`. The YouTrack VCS integration is connected to this repository: any commit whose message contains a `talk2me-N` reference is automatically linked to that ticket.

| Ticket range | Sprint / phase |
|---|---|
| talk2me-1 – talk2me-30 | Inception (W1–W5) |
| talk2me-31 – talk2me-100 | Elaboration (W6–W9) |
| talk2me-101+ | Construction / midterm |

Related tickets for key areas:

- **UC specifications:** talk2me-1 (UC-O01), talk2me-2 (UC-J01), talk2me-3 (UC-F01), talk2me-4 (UC-P01), talk2me-5 (UC-P02)
- **Flutter implementation:** talk2me-52 (scaffold), talk2me-63 (UC-O01 screen), talk2me-64 (UC-J01 screen)
- **FastAPI backend:** talk2me-53 (Whisper), talk2me-54 (feedback endpoint)
- **BDD / Gherkin:** talk2me-71 (scenario mapping), talk2me-72 (Cucumber screencast)
- **Architecture (SAD):** talk2me-61
- **SRS:** talk2me-11

## Commit convention

Prefix commit messages with the YouTrack issue ID so commits are linked automatically:

```
talk2me-52: Set up Flutter project scaffold
talk2me-63: Implement onboarding screen (UC-O01)
```



A Flutter app with Whisper running on the phone (`whisper_ggml`) and SQLite through drift, plus a Python FastAPI backend that calls Anthropic's Claude. We have not decided on hosting yet.

## Run it (Mac, iOS Simulator)

Tested with Flutter 3.50, Xcode 27 and Python 3.14 on an Apple Silicon Mac. Android is not set up yet.

### One-time setup

1. **Xcode** from the App Store, then:
   ```bash
   sudo sh -c 'xcode-select -s /Applications/Xcode.app/Contents/Developer && xcodebuild -runFirstLaunch'
   sudo xcodebuild -license accept
   xcodebuild -downloadPlatform iOS
   ```
2. **Flutter 3.50+**: in VS Code install the Flutter extension, run **Flutter: New Project** from the Command Palette, choose **Download SDK**, then **Add SDK to PATH**. `flutter doctor` must show ✓ for Flutter and Xcode. Android and CocoaPods are not needed.
3. **Anthropic API key**: create one in the [Claude Console](https://console.anthropic.com) under **API keys**. Store it in the macOS Keychain (the command asks for it twice) and load it in every new Terminal window:
   ```bash
   security add-generic-password -a "$USER" -s ANTHROPIC_API_KEY -w
   echo 'export ANTHROPIC_API_KEY="$(security find-generic-password -a "$USER" -s ANTHROPIC_API_KEY -w 2>/dev/null)"' >> ~/.zshrc
   source ~/.zshrc
   ```
   Never put the key in code, in Git or in a chat.
4. **Whisper model** (about 57 MB, not in Git):
   ```bash
   cd app
   curl -L -o assets/ggml-base-q5_1.bin https://huggingface.co/ggerganov/whisper.cpp/resolve/main/ggml-base-q5_1.bin
   ```

Paste commands without `# comments`: zsh treats them as arguments.

### Start the backend (Terminal window 1, keep it open)

```bash
cd backend
python3 -m venv .venv && source .venv/bin/activate
pip install -r requirements.txt
pytest
uvicorn main:app --host 127.0.0.1 --port 8000
```

### Start the app (Terminal window 2)

```bash
cd app
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter test
xcrun simctl list devices available | grep iPhone
xcrun simctl boot "iPhone 17"
open -a Simulator
flutter run
```

Use any iPhone name from the list in `simctl boot`. With Xcode 27 the Simulator app is called DeviceHub (`open -a DeviceHub`). The first build takes a few minutes. In the `flutter run` window, `R` restarts the app and `q` quits.

### What to try

1. **Set up a learner profile (UC-O01):** choose English or German and a level, then tap **Continue** and **Finish setup**. The empty journal opens.
2. **Record an entry (UC-J01):** tap **Record**, allow the microphone, speak for at least 30 seconds and tap **Stop and save**. The transcript and **Play** appear.
3. **Get feedback (UC-F01):** **Get feedback** shows grammar and vocabulary suggestions. If you open it again, you see the saved feedback without a new request: no new `POST /feedback` line appears in window 1.
4. **Offline:** stop the backend with Ctrl+C, record another entry and tap **Get feedback**. The app explains that it needs a connection and keeps the entry.
5. **History (UC-P01):** the clock icon lists every entry, newest first. Open one to play it, see its feedback or delete it.
6. **Profile (UC-P02):** the person icon shows your language, level and the patterns sent with feedback requests. **Edit profile** changes the language or level. **Delete all my data** removes everything and returns to setup.

To start again from setup, delete the app: `xcrun simctl uninstall booted de.dhbw.talk2me.talk2me`.

### If something fails

- **`502 Bad Gateway` in window 1:** the `WARNING` line above it gives the reason. `authentication_error` means the key is missing or wrong in that window. Run `source ~/.zshrc` and restart uvicorn.
- **`No supported devices connected`:** boot an iPhone with `xcrun simctl boot` first.
- **Build errors after pulling:** run `flutter clean`, then the app commands again.

To check that every scenario is mapped to a use case, run `npm ci && npm run check` in the repository root.

![Overall use case diagram](docs/diagrams/use_case_diagram.png)
