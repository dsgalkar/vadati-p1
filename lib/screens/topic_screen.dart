import 'dart:math';
import 'package:flutter/material.dart';
import '../utils/topics.dart';
import 'practice_screen.dart';

class TopicScreen extends StatefulWidget {
  const TopicScreen({super.key});

  @override
  State<TopicScreen> createState() => _TopicScreenState();
}

class _TopicScreenState extends State<TopicScreen>
    with SingleTickerProviderStateMixin {
  String currentTopic = Topics.list.first;

  void generateTopic() {
    final random = Random();
    setState(() {
      currentTopic =
          Topics.list[random.nextInt(Topics.list.length)];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Your Topic")),
      body: Center(
  child: Padding(
    padding: const EdgeInsets.symmetric(horizontal: 24),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [

        // Topic Card
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(30),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.2),
                blurRadius: 15,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Text(
            currentTopic,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),

        const SizedBox(height: 60),

        // Generate Button
        SizedBox(
          width: double.infinity,
          height: 55,
          child: ElevatedButton(
            onPressed: generateTopic,
            child: const Text(
              "Generate New Topic",
              style: TextStyle(fontSize: 16),
            ),
          ),
        ),

        const SizedBox(height: 20),

        // Start Speaking Button
        SizedBox(
          width: double.infinity,
          height: 55,
          child: ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) =>
                      PracticeScreen(topic: currentTopic),
                ),
              );
            },
            child: const Text(
              "Start Speaking",
              style: TextStyle(fontSize: 16),
            ),
          ),
        ),
      ],
    ),
  ),
),
