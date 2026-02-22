import 'dart:io';
import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  List<File> recordings = [];
  final AudioPlayer _mainPlayer = AudioPlayer();

  String? currentlyPlayingPath;
  PlayerState playerState = PlayerState.stopped;

  final Map<String, String> durationCache = {};

  @override
  void initState() {
    super.initState();
    loadRecordings();

    _mainPlayer.onPlayerStateChanged.listen((state) {
      if (!mounted) return;

      setState(() {
        playerState = state;
      });

      if (state == PlayerState.completed) {
        currentlyPlayingPath = null;
      }
    });
  }

  Future<void> loadRecordings() async {
    final dir = await getApplicationDocumentsDirectory();

    final files = dir
        .listSync()
        .where((file) => file.path.endsWith('.m4a'))
        .map((file) => File(file.path))
        .toList();

    // Sort newest first
    files.sort((a, b) =>
        b.lastModifiedSync().compareTo(a.lastModifiedSync()));

    setState(() {
      recordings = files;
    });

    for (var file in files) {
      loadDuration(file.path);
    }
  }

  Future<void> loadDuration(String path) async {
    if (durationCache.containsKey(path)) return;

    final player = AudioPlayer();
    await player.setSource(DeviceFileSource(path));
    final duration = await player.getDuration();

    if (duration != null) {
      final minutes = duration.inMinutes;
      final seconds = duration.inSeconds % 60;

      durationCache[path] =
          "${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}";
    } else {
      durationCache[path] = "00:00";
    }

    await player.dispose();
    if (mounted) setState(() {});
  }

  Future<void> togglePlay(String path) async {
    if (currentlyPlayingPath == path &&
        playerState == PlayerState.playing) {
      await _mainPlayer.stop();
      currentlyPlayingPath = null;
    } else {
      await _mainPlayer.stop();
      await _mainPlayer.play(DeviceFileSource(path));
      currentlyPlayingPath = path;
    }
    if (mounted) setState(() {});
  }

  Future<void> shareFile(String path) async {
    await Share.shareXFiles([XFile(path)]);
  }

  Future<void> renameFile(File file) async {
    final controller = TextEditingController(
      text: file.path.split('/').last.replaceAll(".m4a", ""),
    );

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Rename Recording"),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(hintText: "Enter new name"),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () async {
              final dir = file.parent.path;
              final newPath = "$dir/${controller.text}.m4a";
              await file.rename(newPath);
              Navigator.pop(context);
              loadRecordings();
            },
            child: const Text("Save"),
          ),
        ],
      ),
    );
  }

  Future<void> deleteFile(File file) async {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Delete Recording"),
        content:
            const Text("Are you sure you want to delete this recording?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () async {
              await file.delete();
              Navigator.pop(context);
              loadRecordings();
            },
            child: const Text(
              "Delete",
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }

  String formatDate(DateTime date) {
    return "${date.day}/${date.month}/${date.year}";
  }

  @override
  void dispose() {
    _mainPlayer.dispose();
    super.dispose();
  }

    @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("History")),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: recordings.isEmpty
            ? const Center(
                child: Text(
                  "No recordings yet",
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.grey,
                  ),
                ),
              )
            : ListView.builder(
                itemCount: recordings.length,
                itemBuilder: (context, index) {
                  final file = recordings[index];
                  final fileName =
                      file.path.split('/').last.replaceAll(".m4a", "");
                  final modifiedDate =
                      formatDate(file.lastModifiedSync());

                  return Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.15),
                          blurRadius: 12,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          fileName,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          modifiedDate,
                          style: const TextStyle(color: Colors.grey),
                        ),
                        const SizedBox(height: 10),

                        Row(
                          children: [
                            IconButton(
                              icon: Icon(
                                currentlyPlayingPath == file.path &&
                                        playerState ==
                                            PlayerState.playing
                                    ? Icons.stop
                                    : Icons.play_arrow,
                              ),
                              onPressed: () => togglePlay(file.path),
                            ),
                            IconButton(
                              icon: const Icon(Icons.share),
                              onPressed: () => shareFile(file.path),
                            ),
                            IconButton(
                              icon: const Icon(Icons.edit),
                              onPressed: () => renameFile(file),
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete,
                                  color: Colors.red),
                              onPressed: () => deleteFile(file),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
      ),
    );
  }
}
