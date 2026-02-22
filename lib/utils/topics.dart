import 'dart:math';
import 'package:flutter/material.dart';
import '../screens/practice_screen.dart';

class Topics {
  static List<String> list = [
    "Impact of AI on society",
    "Mobile phones: boon or curse",
    "My dream career",
    "Future of IoT",
    "Social media effects",
    "Role of youth in nation building",
    "Importance of public speaking",
    "Importance of time management",
    "Online learning vs classroom learning",
    "Role of technology in education",
    "Should homework be banned",
    "Benefits of reading books",
    "Importance of discipline in life",
    "Is social media addictive",
    "Role of sports in student life",
    "Advantages of early rising",
    "Importance of goal setting",
    "Is coding essential for everyone",
    "Impact of smartphones on students",
    "Should exams be removed",
    "Role of parents in career choice",
    "Value of hard work",
    "Smart work vs hard work",
    "Importance of teamwork",
    "Leadership qualities in students",
    "Benefits of meditation",
    "Importance of mental health awareness",
    "Is online privacy a myth",
    "Future of electric vehicles",
    "Work from home vs office work",
    "Impact of gaming on youth",
    "Importance of financial literacy",
    "Digital India mission impact",
    "Future of robotics",
    "Should AI replace human jobs",
    "Importance of communication skills",
    "Role of engineers in society",
    "Climate change and its effects",
    "Importance of water conservation",
    "Plastic pollution solutions",
    "Is fast food harmful",
    "Benefits of daily exercise",
    "Importance of healthy lifestyle",
    "Role of teachers in nation building",
    "Should college education be free",
    "Future of space exploration",
    "Is cryptocurrency the future",
    "Impact of globalization",
    "Importance of cultural diversity",
    "Women empowerment in India",
    "Role of startups in economy",
    "Future of remote learning",
    "Importance of cybersecurity",
    "Should voting be compulsory",
    "Role of media in society",
    "Importance of ethical hacking",
    "Future of smart cities",
  ];
}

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
      currentTopic =
          Topics.list[random.nextInt(Topics.list.length)];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Your Topic"),
      ),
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
                      color: Colors.grey.withOpacity(0.15),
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

              const SizedBox(height: 50),

              // Generate Topic Button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6C63FF),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: generateTopic,
                  child: const Text(
                    "Generate New Topic",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Start Speaking Button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6C63FF),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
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
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
