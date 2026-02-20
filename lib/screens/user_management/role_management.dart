import 'package:flutter/material.dart';

class RoleManagement extends StatelessWidget {
  const RoleManagement({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF111418),
      appBar: AppBar(
        title: const Text('Role Management'),
        backgroundColor: const Color(0xFF111418),
        foregroundColor: Colors.white,
      ),
      body: const Center(
        child: Text(
          'Role Management',
          style: TextStyle(color: Colors.white, fontSize: 18),
        ),
      ),
    );
  }
}
