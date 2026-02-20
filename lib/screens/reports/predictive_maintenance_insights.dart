import 'package:flutter/material.dart';

class PredictiveMaintenanceInsights extends StatelessWidget {
  const PredictiveMaintenanceInsights({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF111418),
      appBar: AppBar(
        title: const Text('Predictive Maintenance Insights'),
        backgroundColor: const Color(0xFF111418),
        foregroundColor: Colors.white,
      ),
      body: const Center(
        child: Text(
          'Predictive Maintenance Insights',
          style: TextStyle(color: Colors.white, fontSize: 18),
        ),
      ),
    );
  }
}
