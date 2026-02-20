import 'package:flutter/material.dart';
import '../utils/app_colors.dart';

class NotificationsSettingsScreen extends StatefulWidget {
  const NotificationsSettingsScreen({super.key});

  @override
  State<NotificationsSettingsScreen> createState() => _NotificationsSettingsScreenState();
}

class _NotificationsSettingsScreenState extends State<NotificationsSettingsScreen> {
  bool _pushNotifications = true;
  bool _emailNotifications = true;
  bool _bidNotifications = true;
  bool _auctionEndingNotifications = true;
  bool _outbidNotifications = true;
  bool _newListingsNotifications = false;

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
        title: const Text('Notifications', style: TextStyle(color: AppColors.textDark)),
        centerTitle: true,
      ),
      body: ListView(
        children: [
          _buildSection('General'),
          _buildSwitchTile('Push Notifications', 'Receive push notifications', _pushNotifications, (value) {
            setState(() => _pushNotifications = value);
          }),
          _buildSwitchTile('Email Notifications', 'Receive email notifications', _emailNotifications, (value) {
            setState(() => _emailNotifications = value);
          }),
          const Divider(),
          _buildSection('Auction Notifications'),
          _buildSwitchTile('Bid Notifications', 'When someone bids on your auction', _bidNotifications, (value) {
            setState(() => _bidNotifications = value);
          }),
          _buildSwitchTile('Auction Ending', 'When your auction is ending soon', _auctionEndingNotifications, (value) {
            setState(() => _auctionEndingNotifications = value);
          }),
          _buildSwitchTile('Outbid Alerts', 'When you are outbid', _outbidNotifications, (value) {
            setState(() => _outbidNotifications = value);
          }),
          _buildSwitchTile('New Listings', 'New items in your categories', _newListingsNotifications, (value) {
            setState(() => _newListingsNotifications = value);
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
}
