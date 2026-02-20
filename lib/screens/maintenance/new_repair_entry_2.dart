import 'package:flutter/material.dart';

class NewRepairEntry2 extends StatelessWidget {
  const NewRepairEntry2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF111418),
      appBar: AppBar(
        title: const Text('New Repair Entry'),
        backgroundColor: const Color(0xFF111418),
        foregroundColor: Colors.white,
      ),
      body: const Center(
        child: Text(
          'New Repair Entry 2',
          style: TextStyle(color: Colors.white, fontSize: 18),
        ),
      ),
    );
  }
}
