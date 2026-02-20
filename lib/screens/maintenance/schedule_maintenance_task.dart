import 'package:flutter/material.dart';

class ScheduleMaintenanceTask extends StatelessWidget {
  const ScheduleMaintenanceTask({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF111418),
      appBar: AppBar(
        title: const Text('Schedule Maintenance Task'),
        backgroundColor: const Color(0xFF111418),
        foregroundColor: Colors.white,
      ),
      body: const Center(
        child: Text(
          'Schedule Maintenance Task',
          style: TextStyle(color: Colors.white, fontSize: 18),
        ),
      ),
    );
  }
}
