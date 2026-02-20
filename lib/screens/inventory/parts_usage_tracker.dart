import 'package:flutter/material.dart';

class PartsUsageTracker extends StatelessWidget {
  const PartsUsageTracker({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF111418),
      appBar: AppBar(
        title: const Text('Parts Usage Tracker'),
        backgroundColor: const Color(0xFF111418),
        foregroundColor: Colors.white,
      ),
      body: const Center(
        child: Text(
          'Parts Usage Tracker',
          style: TextStyle(color: Colors.white, fontSize: 18),
        ),
      ),
    );
  }
}
