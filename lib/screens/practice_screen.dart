import 'dart:async';
import 'package:flutter/material.dart';
import '../services/audio_service.dart';

class PracticeScreen extends StatefulWidget {
  final String topic;

  const PracticeScreen({super.key, required this.topic});

  @override
  State<PracticeScreen> createState() => _PracticeScreenState();
}

class _PracticeScreenState extends State<PracticeScreen> {
  final AudioService _audioService = AudioService();

  bool isRecording = false;
  int seconds = 0;
  Timer? _timer;

  void startTimer() {
    seconds = 0;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        seconds++;
      });
    });
  }

  void stopTimer() {
    _timer?.cancel();
  }

  Future<void> startRecording() async {
    await _audioService.startRecording();
    startTimer();
    setState(() {
      isRecording = true;
    });
  }

  Future<void> stopRecording() async {
    stopTimer();
    await _audioService.stopRecording();

    setState(() {
      isRecording = false;
    });

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Recording saved!")),
    );
  }

  String formatTime(int secs) {
    final minutes = secs ~/ 60;
    final remainingSeconds = secs % 60;
    return '${minutes.toString().padLeft(2, '0')}:${remainingSeconds.toString().padLeft(2, '0')}';
  }

  @override
  void dispose() {
    _timer?.cancel();
    _audioService.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Practice")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              widget.topic,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 20),
            ),
            const SizedBox(height: 40),

            // Timer
            Text(
              formatTime(seconds),
              style: const TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 40),

            ElevatedButton(
              onPressed: isRecording ? stopRecording : startRecording,
              style: ElevatedButton.styleFrom(
                backgroundColor:
                    isRecording ? Colors.red : Colors.deepPurple,
                padding:
                    const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
              ),
              child: Text(
                isRecording ? "Stop Recording" : "Start Recording",
                style: const TextStyle(fontSize: 18),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
