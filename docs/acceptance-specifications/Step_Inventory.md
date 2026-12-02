# Step definitions

The three [feature files](../../app/test) run as Flutter widget tests through [bdd_widget_test](https://pub.dev/packages/bdd_widget_test). `dart run build_runner build` generates one Dart test per feature, and each step is a function in [app/test/step](../../app/test/step), shared by every feature that uses the same wording.

| Part | Purpose |
| --- | --- |
| `Given` | Establish independent profile, entry, storage or service conditions. |
| `When` | Perform a learner action, such as choosing a value or requesting feedback. |
| `Then` | Check an observable result, stored data or privacy condition. |

Each scenario starts from a fresh in-memory database. [world.dart](../../app/test/support/world.dart) replaces the microphone, on-device Whisper and the feedback server with fakes, records everything that would leave the device, and can make the next save fail.

Before adding a step, reuse a matching one where its meaning fits. New steps must perform a real action or assertion. Empty passing bodies must not stand in for unfinished work.

From `app/`, run `flutter test`. From the repository root, `npm run check` confirms every scenario is mapped to a use case path.
