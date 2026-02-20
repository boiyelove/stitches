import 'package:flutter/material.dart';

class MachineDetails2 extends StatelessWidget {
  const MachineDetails2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF111418),
      appBar: AppBar(
        title: const Text('Machine Details'),
        backgroundColor: const Color(0xFF111418),
        foregroundColor: Colors.white,
      ),
      body: const Center(
        child: Text(
          'Machine Details 2',
          style: TextStyle(color: Colors.white, fontSize: 18),
        ),
      ),
    );
  }
}
