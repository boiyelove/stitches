import 'package:flutter/material.dart';

class MaintenanceAlertsNotifications extends StatelessWidget {
  const MaintenanceAlertsNotifications({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF111418),
      body: Column(
        children: [
          // Header
          Container(
            padding: const EdgeInsets.fromLTRB(16, 44, 16, 8),
            child: Row(
              children: [
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                ),
                const Expanded(
                  child: Text(
                    'Alerts & Notifications',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.pushNamed(context, '/notifications'),
                  icon: const Icon(Icons.settings, color: Colors.white),
                ),
              ],
            ),
          ),
          
          // Filter Buttons
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildFilterButton('Urgency'),
                  const SizedBox(width: 12),
                  _buildFilterButton('Machine'),
                  const SizedBox(width: 12),
                  _buildFilterButton('Type'),
                ],
              ),
            ),
          ),
          
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  _buildAlertItem(
                    'Routine Checkup',
                    'Machine A - Scheduled Maintenance',
                    '2d ago',
                    Icons.notifications,
                    Colors.blue,
                  ),
                  _buildAlertItem(
                    'Critical Alert',
                    'Machine B - Overheating',
                    '1d ago',
                    Icons.warning,
                    Colors.red,
                  ),
                  _buildAlertItem(
                    'Maintenance Required',
                    'Machine C - Filter Replacement',
                    '3d ago',
                    Icons.build,
                    Colors.orange,
                  ),
                  _buildAlertItem(
                    'Low Stock Alert',
                    'Oil Filter - 5 units remaining',
                    '4d ago',
                    Icons.inventory,
                    Colors.yellow,
                  ),
                  _buildAlertItem(
                    'Scheduled Maintenance',
                    'CNC Mill - Monthly Service',
                    '5d ago',
                    Icons.schedule,
                    Colors.green,
                  ),
                  _buildAlertItem(
                    'Part Replacement',
                    'Lathe - Belt needs replacement',
                    '1w ago',
                    Icons.settings,
                    Colors.purple,
                  ),
                  _buildAlertItem(
                    'Calibration Due',
                    'Welder - Annual calibration',
                    '1w ago',
                    Icons.tune,
                    Colors.teal,
                  ),
                  _buildAlertItem(
                    'Safety Inspection',
                    'Compressor - Safety check required',
                    '2w ago',
                    Icons.security,
                    Colors.indigo,
                  ),
                  
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomNavBar(context),
    );
  }

  Widget _buildFilterButton(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFF283039),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            text,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(width: 4),
          const Icon(
            Icons.keyboard_arrow_down,
            color: Colors.white,
            size: 20,
          ),
        ],
      ),
    );
  }

  Widget _buildAlertItem(String title, String subtitle, String time, IconData icon, Color iconColor) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: const Color(0xFF283039),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              icon,
              color: iconColor,
              size: 24,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: Color(0xFF9DABB9),
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          Text(
            time,
            style: const TextStyle(
              color: Color(0xFF9DABB9),
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavBar(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF1C2127),
        border: Border(
          top: BorderSide(color: Color(0xFF283039), width: 1),
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildNavItem(Icons.home, 'Dashboard', false, () => Navigator.pushNamed(context, '/dashboard1')),
              _buildNavItem(Icons.build, 'Machines', false, () => Navigator.pushNamed(context, '/machine1')),
              _buildNavItem(Icons.add, 'Add Entry', false, () => Navigator.pushNamed(context, '/repair1')),
              _buildNavItem(Icons.notifications, 'Alerts', true, () {}),
              _buildNavItem(Icons.settings, 'Settings', false, () => Navigator.pushNamed(context, '/user-settings')),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, bool isActive, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: isActive ? Colors.white : const Color(0xFF9DABB9),
            size: 24,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              color: isActive ? Colors.white : const Color(0xFF9DABB9),
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
