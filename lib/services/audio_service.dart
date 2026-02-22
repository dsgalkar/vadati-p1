import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';

class AudioService {
  final AudioRecorder _recorder = AudioRecorder();

  String? _currentPath;

  String? get currentPath => _currentPath;

  /// Check microphone permission
  Future<bool> _checkPermission() async {
    return await _recorder.hasPermission();
  }

  /// Generate unique file path
  Future<String> _generateFilePath() async {
    final dir = await getApplicationDocumentsDirectory();

    final timestamp = DateTime.now()
        .toIso8601String()
        .replaceAll(":", "-");

    return "${dir.path}/Vadati_$timestamp.m4a";
  }

  /// Start recording
  Future<void> startRecording() async {
    final hasPermission = await _checkPermission();

    if (!hasPermission) {
      throw Exception("Microphone permission not granted");
    }

    _currentPath = await _generateFilePath();

    await _recorder.start(
      const RecordConfig(
        encoder: AudioEncoder.aacLc,
        bitRate: 128000,
        sampleRate: 44100,
      ),
      path: _currentPath!,
    );
  }

  /// Stop recording
  Future<String?> stopRecording() async {
    final path = await _recorder.stop();

    if (path != null && File(path).existsSync()) {
      return path;
    }

    return null;
  }

  /// Check if currently recording
  Future<bool> isRecording() async {
    return await _recorder.isRecording();
  }

  /// Dispose recorder safely
  Future<void> dispose() async {
    await _recorder.dispose();
  }
}
