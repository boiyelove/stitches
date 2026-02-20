import 'package:flutter/material.dart';
import 'screens/active_downloads_screen.dart';
import 'screens/completed_downloads_screen.dart';
import 'screens/settings_screen.dart';

void main() {
  runApp(const DownloaderApp());
}

class DownloaderApp extends StatelessWidget {
  const DownloaderApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Downloader',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFF111714),
        fontFamily: 'Spline Sans',
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const ActiveDownloadsScreen(),
    const CompletedDownloadsScreen(),
    const SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: Color(0xFF29382F))),
          color: Color(0xFF1C2620),
        ),
        child: SafeArea(
          child: Container(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildNavItem(0, Icons.download, 'Active'),
                _buildNavItem(1, Icons.check_circle, 'Completed'),
                _buildNavItem(2, Icons.settings, 'Settings'),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(int index, IconData icon, String label) {
    final isSelected = _currentIndex == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _currentIndex = index),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                height: 32,
                width: 32,
                decoration: isSelected 
                  ? const BoxDecoration(
                      color: Colors.transparent,
                      shape: BoxShape.circle,
                    )
                  : null,
                child: Icon(
                  isSelected 
                    ? (index == 0 ? Icons.download : index == 1 ? Icons.check_circle : Icons.settings)
                    : (index == 0 ? Icons.download_outlined : index == 1 ? Icons.check_circle_outline : Icons.settings_outlined),
                  color: isSelected ? Colors.white : const Color(0xFF9EB7A8),
                  size: 24,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(
                  color: isSelected ? Colors.white : const Color(0xFF9EB7A8),
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0.015,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
