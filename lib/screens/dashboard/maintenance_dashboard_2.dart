import 'package:flutter/material.dart';

class MaintenanceDashboard2 extends StatelessWidget {
  const MaintenanceDashboard2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF111418),
      appBar: AppBar(
        title: const Text('Dashboard 2'),
        backgroundColor: const Color(0xFF111418),
        foregroundColor: Colors.white,
      ),
      body: const Center(
        child: Text(
          'Maintenance Dashboard 2',
          style: TextStyle(color: Colors.white, fontSize: 18),
        ),
      ),
    );
  }
}
