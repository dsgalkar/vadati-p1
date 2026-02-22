import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const VadatiApp());
}

class VadatiApp extends StatelessWidget {
  const VadatiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Vadati',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
      ),
      home: const HomeScreen(),
    );
  }
}
