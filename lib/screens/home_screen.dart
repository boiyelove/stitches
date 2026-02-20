import 'package:flutter/material.dart';
import 'smtp_test_screen.dart';
import 'dkim_checker_screen.dart';
import 'imap_test_screen.dart';
import 'internet_test_screen.dart';
import 'ssl_checker_screen.dart';
import 'settings_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Toolbox'),
        backgroundColor: const Color(0xFF111A22),
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const SettingsScreen()),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildToolCard(
            context,
            'SMTP Test',
            'Test SMTP server connection',
            Icons.email,
            () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SmtpTestScreen())),
          ),
          _buildToolCard(
            context,
            'DKIM Checker',
            'Check DKIM records',
            Icons.security,
            () => Navigator.push(context, MaterialPageRoute(builder: (_) => const DkimCheckerScreen())),
          ),
          _buildToolCard(
            context,
            'IMAP Test',
            'Test IMAP connection',
            Icons.inbox,
            () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ImapTestScreen())),
          ),
          _buildToolCard(
            context,
            'Internet Test',
            'Test internet connection',
            Icons.wifi,
            () => Navigator.push(context, MaterialPageRoute(builder: (_) => const InternetTestScreen())),
          ),
          _buildToolCard(
            context,
            'SSL Checker',
            'Check SSL certificate',
            Icons.lock,
            () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SslCheckerScreen())),
          ),
        ],
      ),
    );
  }

  Widget _buildToolCard(BuildContext context, String title, String subtitle, IconData icon, VoidCallback onTap) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      color: const Color(0xFF233648),
      child: ListTile(
        leading: Icon(icon, color: const Color(0xFF1173D4), size: 32),
        title: Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle, style: const TextStyle(color: Colors.grey)),
        trailing: const Icon(Icons.arrow_forward_ios, color: Colors.grey),
        onTap: onTap,
      ),
    );
  }
}
