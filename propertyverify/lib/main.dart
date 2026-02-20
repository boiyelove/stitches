import 'package:flutter/material.dart';
import 'screens/welcome_screen.dart';

void main() {
  runApp(const PropertyVerifyApp());
}

class PropertyVerifyApp extends StatelessWidget {
  const PropertyVerifyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Property Verify',
      theme: ThemeData(
        fontFamily: 'Spline Sans',
        useMaterial3: true,
      ),
      home: const WelcomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
