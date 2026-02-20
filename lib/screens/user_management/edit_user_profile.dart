import 'package:flutter/material.dart';

class EditUserProfile extends StatelessWidget {
  const EditUserProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF111418),
      appBar: AppBar(
        title: const Text('Edit User Profile'),
        backgroundColor: const Color(0xFF111418),
        foregroundColor: Colors.white,
      ),
      body: const Center(
        child: Text(
          'Edit User Profile',
          style: TextStyle(color: Colors.white, fontSize: 18),
        ),
      ),
    );
  }
}
