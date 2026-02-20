import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/home_screen.dart';
import 'screens/gate_pass_generation_screen.dart';
import 'screens/gate_pass_display_screen.dart';
import 'screens/gate_pass_confirmation_screen.dart';
import 'screens/visitor_entry_log_screen.dart';
import 'screens/visitor_entry_log_with_search_screen.dart';
import 'screens/visitor_exit_log_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GatePass',
      theme: ThemeData(
        textTheme: GoogleFonts.splineSansTextTheme(),
        scaffoldBackgroundColor: const Color(0xFF122118),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF122118),
          foregroundColor: Colors.white,
        ),
      ),
      home: const HomeScreen(),
      routes: {
        '/home': (context) => const HomeScreen(),
        '/generate': (context) => const GatePassGenerationScreen(),
        '/display': (context) => const GatePassDisplayScreen(),
        '/confirm': (context) => const GatePassConfirmationScreen(),
        '/entry-log': (context) => const VisitorEntryLogScreen(),
        '/entry-log-search': (context) => const VisitorEntryLogWithSearchScreen(),
        '/exit-log': (context) => const VisitorExitLogScreen(),
      },
    );
  }
}
