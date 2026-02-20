import 'package:flutter/material.dart';
import '../screens/welcome_screen.dart';
import '../screens/select_service_screen.dart';
import '../screens/service_request_history_screen.dart';
import '../screens/user_dashboard_screen.dart';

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
        color: Color(0xFF1B3124),
        border: Border(
          top: BorderSide(color: Color(0xFF264532), width: 1),
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(
                context,
                Icons.home,
                'Home',
                0,
                () => Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => const WelcomeScreen()),
                  (route) => false,
                ),
              ),
              _buildNavItem(
                context,
                Icons.list,
                'Services',
                1,
                () => Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const SelectServiceScreen()),
                ),
              ),
              _buildNavItem(
                context,
                Icons.history,
                'History',
                2,
                () => Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const ServiceRequestHistoryScreen()),
                ),
              ),
              _buildNavItem(
                context,
                Icons.person,
                'Profile',
                3,
                () => Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const UserDashboardScreen()),
                ),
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
    int index,
    VoidCallback onTap,
  ) {
    final isActive = currentIndex == index;
    
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: isActive ? Colors.white : const Color(0xFF96C5A9),
            size: 24,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              color: isActive ? Colors.white : const Color(0xFF96C5A9),
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
