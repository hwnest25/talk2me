# Talk2Me app

The Flutter app for Talk2Me. The [main README](../README.md) explains how to set it up, run it and test it.

- `lib/ui`: one folder per feature (`onboarding`, `journal`, `feedback`, `history`, `profile`), each with its screens and view model.
- `lib/data`: the drift database, the repositories, and the services for the microphone, Whisper and the feedback server.
- `test`: the Gherkin feature files, the tests generated from them, and the step definitions.

The architecture is described in the [Software Architecture Document](../docs/SoftwareArchitectureDocument.md).
