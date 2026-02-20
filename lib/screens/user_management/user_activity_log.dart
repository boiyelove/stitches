import 'package:flutter/material.dart';

class UserActivityLog extends StatelessWidget {
  const UserActivityLog({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF111418),
      appBar: AppBar(
        title: const Text('User Activity Log'),
        backgroundColor: const Color(0xFF111418),
        foregroundColor: Colors.white,
      ),
      body: const Center(
        child: Text(
          'User Activity Log',
          style: TextStyle(color: Colors.white, fontSize: 18),
        ),
      ),
    );
  }
}
