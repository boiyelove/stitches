import 'package:flutter/material.dart';

class BottomNavigation extends StatelessWidget {
  final int currentIndex;
  
  const BottomNavigation({
    super.key,
    required this.currentIndex,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(color: Color(0xFFE5E7EB), width: 1),
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(
                icon: Icons.home,
                label: 'Home',
                isActive: currentIndex == 0,
                onTap: () => Navigator.pushReplacementNamed(context, '/welcome'),
              ),
              _buildNavItem(
                icon: Icons.gavel,
                label: 'Cases',
                isActive: currentIndex == 1,
                onTap: () => Navigator.pushReplacementNamed(context, '/client-case-list'),
              ),
              _buildNavItem(
                icon: Icons.chat_bubble,
                label: 'Messages',
                isActive: currentIndex == 2,
                onTap: () => Navigator.pushReplacementNamed(context, '/case-conversation'),
              ),
              _buildNavItem(
                icon: Icons.person,
                label: 'Profile',
                isActive: currentIndex == 3,
                onTap: () => Navigator.pushReplacementNamed(context, '/lawyer-profile'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required IconData icon,
    required String label,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 24,
            color: isActive ? const Color(0xFF137FEC) : const Color(0xFF6B7280),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: isActive ? const Color(0xFF137FEC) : const Color(0xFF6B7280),
            ),
          ),
        ],
      ),
    );
  }
}
