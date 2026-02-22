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
  List<FileSystemEntity> recordings = [];
  final AudioPlayer _mainPlayer = AudioPlayer();

  String? currentlyPlayingPath;
  PlayerState playerState = PlayerState.stopped;

  // Cache for storing durations separately
  Map<String, String> durationCache = {};

  @override
  void initState() {
    super.initState();
    loadRecordings();

    _mainPlayer.onPlayerStateChanged.listen((state) {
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
        .toList();

    setState(() {
      recordings = files;
    });

    // Preload durations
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
    setState(() {});
  }

  Future<void> shareFile(String path) async {
    await Share.shareXFiles([XFile(path)]);
  }

  Future<void> renameFile(File file) async {
    final controller = TextEditingController(
        text: file.path.split('/').last.replaceAll(".m4a", ""));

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

  @override
  void dispose() {
    _mainPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("History")),
      body: recordings.isEmpty
          ? const Center(child: Text("No recordings yet"))
          : ListView.builder(
              itemCount: recordings.length,
              itemBuilder: (context, index) {
                final file = recordings[index] as File;

                final isPlaying = currentlyPlayingPath == file.path &&
                    playerState == PlayerState.playing;

                return Card(
                  margin: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 6),
                  child: ListTile(
                    title: Text(
                      file.path.split('/').last,
                      overflow: TextOverflow.ellipsis,
                    ),
                    subtitle: Text(
                      durationCache[file.path] ?? "Loading...",
                    ),
                    leading: IconButton(
                      icon: Icon(
                        isPlaying ? Icons.stop : Icons.play_arrow,
                      ),
                      onPressed: () => togglePlay(file.path),
                    ),
                    trailing: PopupMenuButton<String>(
                      onSelected: (value) {
                        if (value == "share") {
                          shareFile(file.path);
                        } else if (value == "rename") {
                          renameFile(file);
                        } else if (value == "delete") {
                          deleteFile(file);
                        }
                      },
                      itemBuilder: (context) => const [
                        PopupMenuItem(
                          value: "share",
                          child: Text("Share"),
                        ),
                        PopupMenuItem(
                          value: "rename",
                          child: Text("Rename"),
                        ),
                        PopupMenuItem(
                          value: "delete",
                          child: Text("Delete"),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
