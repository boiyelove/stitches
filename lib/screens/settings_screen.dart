import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFCF8F8),
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back, color: Color(0xFF1B0E0E)),
                  ),
                  const Expanded(
                    child: Text(
                      'Settings',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Color(0xFF1B0E0E),
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(width: 48),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Preferences Section
                    const Padding(
                      padding: EdgeInsets.fromLTRB(16, 20, 16, 12),
                      child: Text(
                        'Preferences',
                        style: TextStyle(
                          color: Color(0xFF1B0E0E),
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    _buildSettingsItem(
                      'Theme',
                      'Choose your preferred theme',
                      'System',
                    ),
                    _buildSettingsItem(
                      'First Day of Week',
                      'Set the first day of the week',
                      'Monday',
                    ),
                    _buildSettingsItem(
                      'Time Format',
                      'Choose your preferred time format',
                      '24-hour',
                    ),
                    _buildSettingsItem(
                      'Notifications',
                      'Manage notification preferences',
                      'Enabled',
                    ),

                    // Account Section
                    const Padding(
                      padding: EdgeInsets.fromLTRB(16, 32, 16, 12),
                      child: Text(
                        'Account',
                        style: TextStyle(
                          color: Color(0xFF1B0E0E),
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    _buildSettingsItem(
                      'Profile',
                      'Manage your profile information',
                      '',
                    ),
                    _buildSettingsItem(
                      'Data Export',
                      'Export your timesheet data',
                      '',
                    ),
                    _buildSettingsItem(
                      'Backup & Sync',
                      'Backup and synchronize your data',
                      'Auto',
                    ),

                    // About Section
                    const Padding(
                      padding: EdgeInsets.fromLTRB(16, 32, 16, 12),
                      child: Text(
                        'About',
                        style: TextStyle(
                          color: Color(0xFF1B0E0E),
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    _buildSettingsItem(
                      'Version',
                      'App version information',
                      '1.0.0',
                    ),
                    _buildSettingsItem(
                      'Privacy Policy',
                      'Read our privacy policy',
                      '',
                    ),
                    _buildSettingsItem(
                      'Terms of Service',
                      'Read our terms of service',
                      '',
                    ),

                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingsItem(String title, String subtitle, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Color(0xFF1B0E0E),
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                if (subtitle.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      color: Color(0xFF994D51),
                      fontSize: 14,
                    ),
                  ),
                ],
              ],
            ),
          ),
          if (value.isNotEmpty)
            Text(
              value,
              style: const TextStyle(
                color: Color(0xFF1B0E0E),
                fontSize: 16,
              ),
            ),
          if (value.isEmpty)
            const Icon(
              Icons.chevron_right,
              color: Color(0xFF994D51),
              size: 20,
            ),
        ],
      ),
    );
  }
}
