import 'package:flutter/material.dart';

class UserManagementDashboard extends StatelessWidget {
  const UserManagementDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF111418),
      appBar: AppBar(
        title: const Text('User Management Dashboard'),
        backgroundColor: const Color(0xFF111418),
        foregroundColor: Colors.white,
      ),
      body: const Center(
        child: Text(
          'User Management Dashboard',
          style: TextStyle(color: Colors.white, fontSize: 18),
        ),
      ),
    );
  }
}
