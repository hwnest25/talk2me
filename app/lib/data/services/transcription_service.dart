import 'dart:io';

import 'package:flutter/services.dart';
import 'package:whisper_ggml/whisper_ggml.dart';

import 'audio_recorder_service.dart';

/// On-device Whisper. Audio never leaves the phone (SRS 3.6.1).
class TranscriptionService {
  final _whisper = WhisperController();
  static const _model = WhisperModel.base;

  /// Copies the bundled quantized base model to where whisper_ggml loads `base` from.
  Future<bool> ensureModel() async {
    try {
      final file = File(await _whisper.getPath(_model));
      if (await file.exists()) return true;
      final data = await rootBundle.load('assets/ggml-base-q5_1.bin');
      final part = File('${file.path}.part'); // a crash mid-copy must not leave a broken model behind
      await part.parent.create(recursive: true);
      await part.writeAsBytes(data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes), flush: true);
      await part.rename(file.path);
      return true;
    } catch (_) {
      return false;
    }
  }

  /// Returns the transcript, or '' when no speech was recognised.
  Future<String> transcribe(String audioFile, String language) async {
    final result = await _whisper.transcribe(
      model: _model,
      audioPath: await audioPath(audioFile),
      lang: language == 'German' ? 'de' : 'en',
      suppressNonSpeechTokens: true,
    );
    return (result?.transcription.text ?? '').replaceAll(RegExp(r'\[[^\]]*\]'), '').trim(); // drops [BLANK_AUDIO]
  }
}
