import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';

/// Records 16 kHz mono WAV, the format Whisper reads directly.
class AudioRecorderService {
  final _recorder = AudioRecorder();

  /// Asks iOS for microphone access the first time; never called during setup (UC-O01).
  Future<bool> hasPermission() => _recorder.hasPermission();

  /// Starts recording to a new file and returns its name.
  Future<String> start() async {
    final name = 'entry-${DateTime.now().millisecondsSinceEpoch}.wav';
    await _recorder.start(const RecordConfig(encoder: AudioEncoder.wav, sampleRate: 16000, numChannels: 1),
        path: await audioPath(name));
    return name;
  }

  Future<void> stop() => _recorder.stop();

  Future<void> cancel() => _recorder.cancel();

  /// Removes an entry's audio once its database rows are gone (UC-P01 A2, UC-P02 A3). A missing file
  /// counts as removed. A failure is only logged: the delete has committed and cannot be rolled back.
  Future<void> deleteAudio(String name) async {
    try {
      final file = File(await audioPath(name));
      if (await file.exists()) await file.delete();
    } catch (e) {
      debugPrint('Audio $name not removed: $e');
    }
  }
}

/// Entries store a file name, not a full path: iOS can move the app's folder on updates.
Future<String> audioPath(String name) async => '${(await getApplicationDocumentsDirectory()).path}/$name';
