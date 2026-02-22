import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';

class AudioService {
  final AudioRecorder _recorder = AudioRecorder();
  String? _filePath;

  String? get filePath => _filePath;

  Future<void> startRecording() async {
    if (await _recorder.hasPermission()) {
      final dir = await getApplicationDocumentsDirectory();
      _filePath =
          '${dir.path}/vadati_${DateTime.now().millisecondsSinceEpoch}.m4a';

      await _recorder.start(
        const RecordConfig(),
        path: _filePath!,
      );
    }
  }

  Future<String?> stopRecording() async {
    await _recorder.stop();
    return _filePath;
  }

  Future<void> dispose() async {
    await _recorder.dispose();
  }
}
