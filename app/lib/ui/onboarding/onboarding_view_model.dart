import 'package:flutter/foundation.dart';

import '../../data/repositories/profile_repository.dart';

/// UC-O01: choose language and level, read the privacy notice, save the profile.
class OnboardingViewModel extends ChangeNotifier {
  OnboardingViewModel(this._profiles);
  final ProfileRepository _profiles;

  static const languages = ['English', 'German'];
  static const levels = ['Beginner', 'Intermediate', 'Advanced', 'Not sure'];

  String? language;
  String? level;
  bool showErrors = false;
  bool onNotice = false;
  bool saving = false;
  bool saveFailed = false;

  void selectLanguage(String value) {
    language = value;
    notifyListeners();
  }

  void selectLevel(String value) {
    level = value;
    notifyListeners();
  }

  /// "Continue": shows the notice only when both choices are made (A1).
  void next() {
    showErrors = true;
    onNotice = language != null && level != null;
    notifyListeners();
  }

  /// "Back" from the notice keeps the choices (A3).
  void back() {
    onNotice = false;
    saveFailed = false;
    notifyListeners();
  }

  /// "Finish setup" and "Try again" (A5). Returns true once the profile is saved.
  Future<bool> finishSetup() async {
    if (saving) return false; // repeated taps must not create duplicates
    saving = true;
    saveFailed = false;
    notifyListeners();
    try {
      await _profiles.createProfile(language!, level == 'Not sure' ? null : level);
      return true;
    } catch (_) {
      saveFailed = true;
      return false;
    } finally {
      saving = false;
      notifyListeners();
    }
  }
}
