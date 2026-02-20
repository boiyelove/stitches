import 'package:flutter/material.dart';
import 'screens/challenges_screen.dart';

void main() {
  runApp(const MomentoApp());
}

class MomentoApp extends StatelessWidget {
  const MomentoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Momento',
      theme: ThemeData(
        fontFamily: 'Manrope',
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0C7FF2)),
        useMaterial3: true,
      ),
      home: const ChallengesScreen(),
    );
  }
}
