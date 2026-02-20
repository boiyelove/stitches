import 'package:flutter/material.dart';
import '../utils/app_colors.dart';

class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textDark),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Help & Support', style: TextStyle(color: AppColors.textDark)),
        centerTitle: true,
      ),
      body: ListView(
        children: [
          _buildSection('Get Help'),
          _buildListTile('FAQs', 'Frequently asked questions', Icons.help_outline, () {}),
          _buildListTile('Contact Support', 'Get in touch with our team', Icons.email_outlined, () {}),
          _buildListTile('Report a Problem', 'Let us know about issues', Icons.report_outlined, () {}),
          const Divider(),
          _buildSection('About'),
          _buildListTile('Terms of Service', 'Read our terms', Icons.description_outlined, () {}),
          _buildListTile('Privacy Policy', 'Read our privacy policy', Icons.privacy_tip_outlined, () {}),
          _buildListTile('About Auctioneer', 'Version 1.0.0', Icons.info_outline, () {}),
        ],
      ),
    );
  }

  Widget _buildSection(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Text(
        title,
        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.secondary),
      ),
    );
  }

  Widget _buildListTile(String title, String subtitle, IconData icon, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: AppColors.secondary),
      title: Text(title, style: const TextStyle(color: AppColors.textDark)),
      subtitle: Text(subtitle, style: const TextStyle(color: AppColors.secondary, fontSize: 12)),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: AppColors.secondary),
      onTap: onTap,
    );
  }
}
