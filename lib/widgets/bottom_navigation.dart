import 'package:flutter/material.dart';

class BottomNavigation extends StatelessWidget {
  final String currentRoute;
  
  const BottomNavigation({
    super.key,
    required this.currentRoute,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF1B3124),
        border: Border(top: BorderSide(color: Color(0xFF264532))),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(
                context,
                Icons.add_circle,
                'Generate',
                '/generate',
                currentRoute == '/generate',
              ),
              _buildNavItem(
                context,
                Icons.check_circle,
                'Confirm',
                '/confirm',
                currentRoute == '/confirm',
              ),
              _buildNavItem(
                context,
                Icons.list_alt,
                'Entry Log',
                '/entry-log',
                currentRoute == '/entry-log' || currentRoute == '/entry-log-search',
              ),
              _buildNavItem(
                context,
                Icons.logout,
                'Exit Log',
                '/exit-log',
                currentRoute == '/exit-log',
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(
    BuildContext context,
    IconData icon,
    String label,
    String route,
    bool isActive,
  ) {
    return GestureDetector(
      onTap: () {
        if (!isActive) {
          Navigator.pushReplacementNamed(context, route);
        }
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: isActive ? const Color(0xFF38E07B) : const Color(0xFF96C5A9),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              color: isActive ? const Color(0xFF38E07B) : const Color(0xFF96C5A9),
              fontSize: 12,
              fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}
