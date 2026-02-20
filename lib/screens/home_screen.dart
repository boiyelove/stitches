import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF122118),
      appBar: AppBar(
        backgroundColor: const Color(0xFF122118),
        title: const Text(
          'GatePass App',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Welcome to GatePass',
              style: TextStyle(
                color: Colors.white,
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            const Text(
              'Manage visitor access with ease',
              style: TextStyle(
                color: Color(0xFF96C5A9),
                fontSize: 16,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 48),
            _buildNavigationCard(
              context,
              'Generate Pass',
              'Create a new visitor pass',
              Icons.add_circle,
              '/generate',
            ),
            const SizedBox(height: 16),
            _buildNavigationCard(
              context,
              'Display Pass',
              'View generated pass with timer',
              Icons.qr_code,
              '/display',
            ),
            const SizedBox(height: 16),
            _buildNavigationCard(
              context,
              'Confirm Pass',
              'Verify visitor entry code',
              Icons.check_circle,
              '/confirm',
            ),
            const SizedBox(height: 16),
            _buildNavigationCard(
              context,
              'Entry Log',
              'View visitor entry records',
              Icons.list_alt,
              '/entry-log',
            ),
            const SizedBox(height: 16),
            _buildNavigationCard(
              context,
              'Entry Log (Search)',
              'Entry log with search functionality',
              Icons.search,
              '/entry-log-search',
            ),
            const SizedBox(height: 16),
            _buildNavigationCard(
              context,
              'Exit Log',
              'View visitor exit records',
              Icons.logout,
              '/exit-log',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavigationCard(
    BuildContext context,
    String title,
    String subtitle,
    IconData icon,
    String route,
  ) {
    return Card(
      color: const Color(0xFF264532),
      child: ListTile(
        leading: Icon(icon, color: const Color(0xFF4ADE80)),
        title: Text(
          title,
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(color: Color(0xFF96C5A9)),
        ),
        trailing: const Icon(Icons.arrow_forward_ios, color: Color(0xFF96C5A9)),
        onTap: () => Navigator.pushNamed(context, route),
      ),
    );
  }
}
