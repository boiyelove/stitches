import 'package:flutter/material.dart';
import '../utils/app_colors.dart';

class PrivacySettingsScreen extends StatefulWidget {
  const PrivacySettingsScreen({super.key});

  @override
  State<PrivacySettingsScreen> createState() => _PrivacySettingsScreenState();
}

class _PrivacySettingsScreenState extends State<PrivacySettingsScreen> {
  bool _showProfile = true;
  bool _showBidHistory = false;
  bool _showAuctionHistory = true;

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
        title: const Text('Privacy', style: TextStyle(color: AppColors.textDark)),
        centerTitle: true,
      ),
      body: ListView(
        children: [
          _buildSection('Profile Visibility'),
          _buildSwitchTile('Public Profile', 'Allow others to view your profile', _showProfile, (value) {
            setState(() => _showProfile = value);
          }),
          _buildSwitchTile('Show Bid History', 'Display your bidding history', _showBidHistory, (value) {
            setState(() => _showBidHistory = value);
          }),
          _buildSwitchTile('Show Auction History', 'Display your auction history', _showAuctionHistory, (value) {
            setState(() => _showAuctionHistory = value);
          }),
          const Divider(),
          _buildSection('Data & Privacy'),
          _buildListTile('Download My Data', 'Request a copy of your data', Icons.download, () {}),
          _buildListTile('Delete Account', 'Permanently delete your account', Icons.delete_forever, () {
            _showDeleteAccountDialog();
          }),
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

  Widget _buildSwitchTile(String title, String subtitle, bool value, ValueChanged<bool> onChanged) {
    return SwitchListTile(
      title: Text(title, style: const TextStyle(color: AppColors.textDark)),
      subtitle: Text(subtitle, style: const TextStyle(color: AppColors.secondary, fontSize: 12)),
      value: value,
      onChanged: onChanged,
      activeTrackColor: AppColors.primary,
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

  void _showDeleteAccountDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Account'),
        content: const Text('Are you sure you want to delete your account? This action cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Account deletion requested')),
              );
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
