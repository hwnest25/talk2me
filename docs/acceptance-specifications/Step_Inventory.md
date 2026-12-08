# Step definitions

The five feature files in [app/test](../../app/test) run as Flutter widget tests through [bdd_widget_test](https://pub.dev/packages/bdd_widget_test). `dart run build_runner build` turns each feature into a Dart test file. Each step is a function in [app/test/step](../../app/test/step), shared by every feature that uses the same wording.

| Step | Use it to |
| --- | --- |
| `Given` | set up the profile, entries, storage or services a scenario needs |
| `When` | do what the learner does, such as choosing a value or requesting feedback |
| `Then` | check what the learner sees, what is saved, or that nothing was sent |

Each scenario starts with a fresh in-memory database. [world.dart](../../app/test/support/world.dart) replaces the microphone, Whisper and the feedback server with fakes. It records everything that would leave the phone, and it can make the next save or delete fail.

Before adding a step, check whether an existing one already says the same thing. A new step has to perform a real action or check. An empty step that passes is not allowed as a placeholder.

To run the tests, run `flutter test` in `app/`. To run one use case, add its tag, for example `flutter test --tags UC-P01`. The tags are listed in `app/dart_test.yaml`. To check that every scenario is mapped to a use case path, run `npm run check` in the repository root.
