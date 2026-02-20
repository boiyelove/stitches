import 'package:flutter/material.dart';
import '../utils/app_colors.dart';

class SecuritySettingsScreen extends StatelessWidget {
  const SecuritySettingsScreen({super.key});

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
        title: const Text('Security', style: TextStyle(color: AppColors.textDark)),
        centerTitle: true,
      ),
      body: ListView(
        children: [
          _buildListTile(
            context,
            'Change Password',
            'Update your password',
            Icons.lock_outline,
            () => _showChangePasswordDialog(context),
          ),
          _buildListTile(
            context,
            'Two-Factor Authentication',
            'Add an extra layer of security',
            Icons.security,
            () {},
          ),
          _buildListTile(
            context,
            'Active Sessions',
            'Manage your active sessions',
            Icons.devices,
            () {},
          ),
          _buildListTile(
            context,
            'Login History',
            'View your recent login activity',
            Icons.history,
            () {},
          ),
        ],
      ),
    );
  }

  Widget _buildListTile(BuildContext context, String title, String subtitle, IconData icon, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: AppColors.secondary),
      title: Text(title, style: const TextStyle(color: AppColors.textDark)),
      subtitle: Text(subtitle, style: const TextStyle(color: AppColors.secondary, fontSize: 12)),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: AppColors.secondary),
      onTap: onTap,
    );
  }

  void _showChangePasswordDialog(BuildContext context) {
    final currentPasswordController = TextEditingController();
    final newPasswordController = TextEditingController();
    final confirmPasswordController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Change Password'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: currentPasswordController,
              obscureText: true,
              decoration: const InputDecoration(labelText: 'Current Password'),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: newPasswordController,
              obscureText: true,
              decoration: const InputDecoration(labelText: 'New Password'),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: confirmPasswordController,
              obscureText: true,
              decoration: const InputDecoration(labelText: 'Confirm New Password'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Password changed successfully')),
              );
            },
            child: const Text('Change'),
          ),
        ],
      ),
    );
  }
}
