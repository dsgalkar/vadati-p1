import 'dart:math';
import 'package:flutter/material.dart';
import '../utils/topics.dart';
import 'practice_screen.dart';

class TopicScreen extends StatefulWidget {
  const TopicScreen({super.key});

  @override
  State<TopicScreen> createState() => _TopicScreenState();
}

class _TopicScreenState extends State<TopicScreen> {
  String currentTopic = Topics.list.first;

  void generateTopic() {
    final random = Random();
    setState(() {
      currentTopic = Topics.list[random.nextInt(Topics.list.length)];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Your Topic")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              currentTopic,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 22),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: generateTopic,
              child: const Text("New Topic"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => PracticeScreen(topic: currentTopic),
                  ),
                );
              },
              child: const Text("Start Speaking"),
            ),
          ],
        ),
      ),
    );
  }
}

