import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'utils/topics.dart';
import 'screens/history_screen.dart';

void main() {
  runApp(const VadatiApp());
}

class VadatiApp extends StatelessWidget {
  const VadatiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Vadati',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF5F6FA),
        primaryColor: const Color(0xFF6C63FF),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF6C63FF),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF6C63FF),
          foregroundColor: Colors.white,
          centerTitle: true,
          elevation: 0,
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const HomeScreen(),
        '/topic': (context) => const TopicScreen(),
        '/history': (context) => const HistoryScreen(),
      },
    );
  }
}
