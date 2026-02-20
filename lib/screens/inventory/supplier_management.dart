import 'package:flutter/material.dart';

class SupplierManagement extends StatelessWidget {
  const SupplierManagement({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF111418),
      appBar: AppBar(
        title: const Text('Supplier Management'),
        backgroundColor: const Color(0xFF111418),
        foregroundColor: Colors.white,
      ),
      body: const Center(
        child: Text(
          'Supplier Management',
          style: TextStyle(color: Colors.white, fontSize: 18),
        ),
      ),
    );
  }
}
