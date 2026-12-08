import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';

import '../../data/repositories/journal_repository.dart';
import '../../data/services/audio_recorder_service.dart';

/// UC-P01: list saved entries, reopen one, delete one with everything derived from it.
class EntryHistoryViewModel extends ChangeNotifier {
  EntryHistoryViewModel(this._journal, this._recorder) {
    load();
  }

  final JournalRepository _journal;
  final AudioRecorderService _recorder;

  bool loading = true;
  List<HistoryItem> items = [];
  HistoryItem? selected;
  bool deleting = false;
  bool deleteFailed = false;

  AudioPlayer? _player;
  bool _disposed = false;

  /// Also runs after feedback was opened, so the feedback status is current.
  Future<void> load() async {
    items = await _journal.history();
    final id = selected?.entry.id;
    selected = id == null ? null : items.where((i) => i.entry.id == id).firstOrNull;
    loading = false;
    _notify();
  }

  void select(HistoryItem item) {
    selected = item;
    deleteFailed = false;
    _notify();
  }

  Future<void> play() async =>
      (_player ??= AudioPlayer()).play(DeviceFileSource(await audioPath(selected!.entry.audioFile)));

  /// "Delete" and "Try again" (A2, A4). Returns true once the entry is gone.
  Future<bool> deleteSelected() async {
    final entry = selected?.entry;
    if (entry == null || deleting) return false;
    deleting = true;
    deleteFailed = false;
    _notify();
    try {
      await _journal.deleteEntry(entry);
    } catch (e) {
      debugPrint('Entry ${entry.id} not deleted: $e');
      deleting = false;
      deleteFailed = true;
      _notify();
      return false;
    }
    await _recorder.deleteAudio(entry.audioFile);
    deleting = false;
    await load(); // clears the selection: the entry no longer exists
    return true;
  }

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    _player?.dispose();
    super.dispose();
  }
}
