import 'package:flutter/material.dart';
import '../models/settings.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  static final List<SettingItem> _settings = [
    SettingItem(
      title: 'Default download location',
      subtitle: 'Internal storage',
      type: SettingType.location,
    ),
    SettingItem(
      title: 'Maximum concurrent downloads',
      subtitle: '5',
      type: SettingType.concurrent,
    ),
    SettingItem(
      title: 'Network preferences',
      subtitle: 'Wi-Fi only',
      type: SettingType.network,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF111714),
      body: Column(
        children: [
          // Header with back button
          Container(
            color: const Color(0xFF111714),
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: SafeArea(
              bottom: false,
              child: Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: const BoxDecoration(
                      color: Colors.transparent,
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      onPressed: () {
                        // Navigate back - handled by bottom nav
                      },
                      icon: const Icon(
                        Icons.arrow_back,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                  ),
                  const Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(right: 48),
                      child: Text(
                        'Settings',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          letterSpacing: -0.015,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          // Downloads Section Header
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: const Text(
              'Downloads',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
                letterSpacing: -0.015,
              ),
            ),
          ),
          
          // Settings List
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.zero,
              itemCount: _settings.length,
              itemBuilder: (context, index) {
                final setting = _settings[index];
                return _buildSettingItem(setting);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingItem(SettingItem setting) {
    return Container(
      color: const Color(0xFF111714),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Container(
        constraints: const BoxConstraints(minHeight: 72),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    setting.title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      height: 1.5,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    setting.subtitle,
                    style: const TextStyle(
                      color: Color(0xFF9EB7A8),
                      fontSize: 14,
                      height: 1.43,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            Container(
              width: 28,
              height: 28,
              decoration: const BoxDecoration(
                color: Colors.transparent,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.arrow_forward_ios,
                color: Colors.white,
                size: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
