import 'package:flutter/material.dart';

class PartDetails extends StatelessWidget {
  const PartDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF111418),
      appBar: AppBar(
        title: const Text('Part Details'),
        backgroundColor: const Color(0xFF111418),
        foregroundColor: Colors.white,
      ),
      body: const Center(
        child: Text(
          'Part Details',
          style: TextStyle(color: Colors.white, fontSize: 18),
        ),
      ),
    );
  }
}
