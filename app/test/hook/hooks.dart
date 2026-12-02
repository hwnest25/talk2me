import 'dart:async';

import 'package:drift/drift.dart' show driftRuntimeOptions;

import '../support/world.dart';

abstract class Hooks {
  const Hooks._();

  static FutureOr<void> beforeEach(String title, [List<String>? tags]) {
    world = World();
  }

  static FutureOr<void> beforeAll() {
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true; // one in-memory database per scenario, on purpose
  }

  static FutureOr<void> afterEach(String title, bool success, [List<String>? tags]) => world.db.close();

  static FutureOr<void> afterAll() {}
}
