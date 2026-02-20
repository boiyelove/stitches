import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SettingsHubScreen extends StatelessWidget {
  const SettingsHubScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF111418),
      appBar: AppBar(
        title: Text('Settings', style: GoogleFonts.inter(color: Colors.white)),
        backgroundColor: const Color(0xFF111418),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSection('Account', [
            _SettingItem('Personal Settings', Icons.person, '/user-settings', 'Manage your profile and preferences'),
            _SettingItem('Security', Icons.security, null, 'Password and authentication'),
            _SettingItem('Privacy', Icons.privacy_tip, null, 'Data and privacy settings'),
          ], context),
          const SizedBox(height: 16),
          _buildSection('Notifications', [
            _SettingItem('Notification Settings', Icons.notifications, '/notifications', 'Configure alerts and reminders'),
            _SettingItem('Email Preferences', Icons.email, null, 'Email notification settings'),
            _SettingItem('Push Notifications', Icons.notifications_active, null, 'Mobile push settings'),
          ], context),
          const SizedBox(height: 16),
          _buildSection('Application', [
            _SettingItem('Theme', Icons.palette, null, 'Dark/Light mode'),
            _SettingItem('Language', Icons.language, null, 'App language'),
            _SettingItem('Display', Icons.display_settings, null, 'Display preferences'),
          ], context),
          const SizedBox(height: 16),
          _buildSection('Data Management', [
            _SettingItem('Export Data', Icons.download, null, 'Export your data'),
            _SettingItem('Import Data', Icons.upload, null, 'Import data'),
            _SettingItem('Backup', Icons.backup, null, 'Backup settings'),
            _SettingItem('Clear Cache', Icons.delete_sweep, null, 'Clear app cache'),
          ], context),
          const SizedBox(height: 16),
          _buildSection('System', [
            _SettingItem('Database', Icons.storage, null, 'Database management'),
            _SettingItem('Sync Settings', Icons.sync, null, 'Data synchronization'),
            _SettingItem('Network', Icons.wifi, null, 'Network preferences'),
            _SettingItem('Offline Mode', Icons.cloud_off, null, 'Offline settings'),
          ], context),
          const SizedBox(height: 16),
          _buildSection('Support', [
            _SettingItem('Help & Support', Icons.help, '/help-support', 'Get help and support'),
            _SettingItem('About', Icons.info, '/about', 'App information'),
            _SettingItem('Terms of Service', Icons.description, null, 'Legal terms'),
            _SettingItem('Privacy Policy', Icons.policy, null, 'Privacy policy'),
          ], context),
          const SizedBox(height: 16),
          _buildSection('Advanced', [
            _SettingItem('Developer Options', Icons.code, null, 'Advanced settings'),
            _SettingItem('Logs', Icons.bug_report, null, 'View app logs'),
            _SettingItem('Diagnostics', Icons.medical_services, null, 'System diagnostics'),
          ], context),
          const SizedBox(height: 32),
          Center(
            child: TextButton.icon(
              onPressed: () {
                showDialog<void>(
                  context: context,
                  builder: (context) => AlertDialog(
                    backgroundColor: const Color(0xFF1C2127),
                    title: Text('Sign Out', style: GoogleFonts.inter(color: Colors.white)),
                    content: Text('Are you sure you want to sign out?', style: GoogleFonts.inter(color: Colors.white70)),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: Text('Cancel', style: GoogleFonts.inter(color: Colors.white70)),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                          Navigator.pushReplacementNamed(context, '/login');
                        },
                        child: Text('Sign Out', style: GoogleFonts.inter(color: Colors.red)),
                      ),
                    ],
                  ),
                );
              },
              icon: const Icon(Icons.logout, color: Colors.red),
              label: Text('Sign Out', style: GoogleFonts.inter(color: Colors.red, fontSize: 16)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSection(String title, List<_SettingItem> items, BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 8),
          child: Text(
            title,
            style: GoogleFonts.inter(
              color: Colors.white70,
              fontSize: 12,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: const Color(0xFF1C2127),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            children: items.asMap().entries.map((entry) {
              final index = entry.key;
              final item = entry.value;
              return Column(
                children: [
                  ListTile(
                    leading: Icon(item.icon, color: const Color(0xFF007AFF)),
                    title: Text(item.title, style: GoogleFonts.inter(color: Colors.white)),
                    subtitle: item.subtitle != null
                        ? Text(item.subtitle!, style: GoogleFonts.inter(color: Colors.white54, fontSize: 12))
                        : null,
                    trailing: const Icon(Icons.arrow_forward_ios, color: Colors.white54, size: 16),
                    onTap: () {
                      if (item.route != null) {
                        Navigator.pushNamed(context, item.route!);
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('${item.title} - Coming soon'),
                            duration: const Duration(seconds: 1),
                          ),
                        );
                      }
                    },
                  ),
                  if (index < items.length - 1)
                    const Divider(color: Color(0xFF2C3137), height: 1, indent: 56),
                ],
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}

class _SettingItem {
  final String title;
  final IconData icon;
  final String? route;
  final String? subtitle;

  _SettingItem(this.title, this.icon, this.route, [this.subtitle]);
}
