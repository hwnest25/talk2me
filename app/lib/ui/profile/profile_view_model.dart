import 'package:flutter/foundation.dart';

import '../../data/database.dart';
import '../../data/repositories/journal_repository.dart';
import '../../data/repositories/profile_repository.dart';
import '../../data/services/audio_recorder_service.dart';

/// UC-P02: show the profile and what feedback requests share, change language or level, delete all local data.
class ProfileViewModel extends ChangeNotifier {
  ProfileViewModel(this._profiles, this._journal, this._recorder) {
    _load();
  }

  final ProfileRepository _profiles;
  final JournalRepository _journal;
  final AudioRecorderService _recorder;

  LearnerProfile? profile;
  int entryCount = 0;
  List<LearningPattern> patterns = [];

  bool editing = false;
  String? language;
  String? level;
  bool saving = false;
  bool saveFailed = false;
  bool deleting = false;
  bool deleteFailed = false;
  bool _disposed = false;

  /// "Not sure" is saved as no level (UC-O01 A2).
  String get levelLabel => profile?.level ?? 'Not sure';

  Future<void> _load() async {
    final saved = await _profiles.getProfile();
    if (saved != null) {
      entryCount = await _journal.countEntries();
      patterns = await _profiles.topPatterns(saved);
    }
    profile = saved;
    _notify();
  }

  /// "Edit profile" starts from the saved values (step 5).
  void edit() {
    language = profile!.targetLanguage;
    level = levelLabel;
    editing = true;
    saveFailed = false;
    _notify();
  }

  void selectLanguage(String value) {
    language = value;
    _notify();
  }

  void selectLevel(String value) {
    level = value;
    _notify();
  }

  /// "Cancel" discards unsaved choices (A1).
  void cancelEdit() {
    editing = false;
    saveFailed = false;
    _notify();
  }

  /// "Save changes" and "Try again" (A2).
  Future<void> save() async {
    if (saving) return; // repeated taps must not save twice
    saving = true;
    saveFailed = false;
    _notify();
    try {
      await _profiles.updateProfile(profile!.id, language!, level == 'Not sure' ? null : level);
    } catch (e) {
      debugPrint('Profile not updated: $e');
      saving = false;
      saveFailed = true;
      _notify();
      return;
    }
    await _load();
    saving = false;
    editing = false;
    _notify();
  }

  /// "Delete everything" and "Try again" (A3, A5). Returns true once all data is gone.
  Future<bool> deleteAllData() async {
    if (deleting) return false;
    deleting = true;
    deleteFailed = false;
    _notify();
    final List<String> audio;
    try {
      audio = await _profiles.deleteAllData();
    } catch (e) {
      debugPrint('Data not deleted: $e');
      deleting = false;
      deleteFailed = true;
      _notify();
      return false;
    }
    for (final name in audio) {
      await _recorder.deleteAudio(name);
    }
    return true; // stays "deleting" until the app returns to setup
  }

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
