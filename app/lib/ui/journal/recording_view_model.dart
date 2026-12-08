import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/widgets.dart';

import '../../data/database.dart';
import '../../data/repositories/journal_repository.dart';
import '../../data/services/audio_recorder_service.dart';
import '../../data/services/transcription_service.dart';

enum RecordingState { idle, recording, processing }

/// UC-J01: record, save the audio, transcribe on the device, save the transcript.
class RecordingViewModel extends ChangeNotifier {
  RecordingViewModel(this.profile, this._journal, this._recorder, this._transcriber) {
    _lifecycle = AppLifecycleListener(onHide: _interrupted);
    refreshLatest();
  }

  /// Replaced when the learner changes the profile, so new entries use its language (UC-P02).
  LearnerProfile profile;
  final JournalRepository _journal;
  final AudioRecorderService _recorder;
  final TranscriptionService _transcriber;

  static const minSeconds = 30;
  static const maxSeconds = 120; // automatic stop (UC-J01 step 4)

  RecordingState state = RecordingState.idle;
  int elapsed = 0;
  JournalEntry? entry;
  String? message;
  Future<void> Function()? retry;

  Timer? _timer;
  String? _audioFile;
  String? _transcript;
  AudioPlayer? _player;
  late final AppLifecycleListener _lifecycle;
  bool _disposed = false;

  bool get canStop => elapsed >= minSeconds;

  Future<void> startRecording() async {
    message = null;
    retry = null;
    if (!await _recorder.hasPermission()) {
      return _fail('Talk2Me needs microphone access to record. Turn it on in Settings, then try again.', null);
    }
    if (!await _transcriber.ensureModel()) {
      return _fail('The speech model could not be loaded, so recording is not possible.', null);
    }
    _audioFile = await _recorder.start();
    state = RecordingState.recording;
    elapsed = 0;
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      elapsed++;
      if (elapsed >= maxSeconds) stopAndSave();
      _notify();
    });
    _notify();
  }

  /// Confirmed "Cancel recording" discards only the unfinished recording (A3).
  Future<void> cancelRecording() async {
    _timer?.cancel();
    await _recorder.cancel();
    state = RecordingState.idle;
    _notify();
  }

  /// A4: the learner leaves Talk2Me while recording. A recording of at least 30 seconds is saved
  /// as usual; a shorter one is discarded and the learner is told why.
  Future<void> _interrupted() async {
    if (state != RecordingState.recording) return;
    if (canStop) return stopAndSave();
    _timer?.cancel();
    await _recorder.cancel();
    _fail('Recording stopped when you left Talk2Me. It was shorter than 30 seconds, so it was not kept.', null);
  }

  Future<void> stopAndSave() async {
    if (state != RecordingState.recording) return;
    _timer?.cancel();
    _busy(); // before the await, so a second tap cannot save twice
    await _recorder.stop();
    await _saveEntry();
  }

  Future<void> _saveEntry() async {
    _busy();
    try {
      entry = await _journal.createEntry(profile, _audioFile!, elapsed);
    } catch (_) {
      return _fail('The recording could not be saved. It is kept so you can try again.', _saveEntry);
    }
    await _transcribe();
  }

  Future<void> _transcribe() async {
    _busy();
    try {
      _transcript = await _transcriber.transcribe(entry!.audioFile, entry!.targetLanguage);
    } catch (_) {
      _transcript = '';
    }
    if (_transcript!.isEmpty) {
      return _fail('No speech was recognised. The audio is saved, so you can try transcribing again.', _transcribe);
    }
    await _saveTranscript();
  }

  Future<void> _saveTranscript() async {
    _busy();
    try {
      await _journal.attachTranscript(entry!.id, _transcript!);
      entry = await _journal.getEntry(entry!.id);
    } catch (_) {
      return _fail('The transcript could not be saved. The audio and transcript are kept so you can try again.',
          _saveTranscript);
    }
    state = RecordingState.idle;
    _notify();
  }

  /// A6 after the learner has left: transcribe a saved entry that still has no transcript.
  Future<void> transcribeAgain() async {
    if (state != RecordingState.idle || entry == null || entry!.transcript != null) return;
    await _transcribe();
  }

  /// Shows the newest entry again, for example after the latest one was deleted (UC-P01 A2).
  Future<void> refreshLatest() async {
    entry = await _journal.latestEntry();
    _notify();
  }

  Future<void> play() async => (_player ??= AudioPlayer()).play(DeviceFileSource(await audioPath(entry!.audioFile)));

  void _busy() {
    state = RecordingState.processing;
    message = null;
    retry = null;
    _notify();
  }

  void _fail(String text, Future<void> Function()? retryAction) {
    state = RecordingState.idle;
    message = text;
    retry = retryAction;
    _notify();
  }

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    _lifecycle.dispose();
    _timer?.cancel();
    _player?.dispose();
    super.dispose();
  }
}
