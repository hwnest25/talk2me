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
}

/// Entries store a file name, not a full path: iOS can move the app's folder on updates.
Future<String> audioPath(String name) async => '${(await getApplicationDocumentsDirectory()).path}/$name';
