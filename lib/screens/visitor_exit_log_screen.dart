import 'package:flutter/material.dart';

class VisitorExitLogScreen extends StatelessWidget {
  const VisitorExitLogScreen({super.key});

  final List<Map<String, String>> visitors = const [
    {'name': 'Ethan Carter', 'time': '10:30 AM', 'code': '#G8W3K', 'avatar': '👨'},
    {'name': 'Olivia Bennett', 'time': '11:15 AM', 'code': '#L4F9N', 'avatar': '👩'},
    {'name': 'Noah Thompson', 'time': '12:00 PM', 'code': '#P2R7X', 'avatar': '👨'},
    {'name': 'Ava Harper', 'time': '12:45 PM', 'code': '#A9B1C', 'avatar': '👩'},
    {'name': 'Liam Foster', 'time': '1:30 PM', 'code': '#D3E5F', 'avatar': '👨'},
    {'name': 'Isabella Hayes', 'time': '2:15 PM', 'code': '#G7H9I', 'avatar': '👩'},
    {'name': 'Lucas Reed', 'time': '3:00 PM', 'code': '#J1K3L', 'avatar': '👨'},
    {'name': 'Mia Coleman', 'time': '3:45 PM', 'code': '#M5N7O', 'avatar': '👩'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF122118),
      body: Column(
        children: [
          Container(
            color: const Color(0xFF122118),
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: IconButton(
                        icon: const Icon(Icons.arrow_back, color: Colors.white, size: 20),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ),
                    const Expanded(
                      child: Text(
                        'Exit Log',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(width: 40),
                  ],
                ),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
              itemCount: visitors.length,
              itemBuilder: (context, index) {
                final visitor = visitors[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 4),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.05),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 24,
                        backgroundColor: const Color(0xFF264532),
                        child: Text(
                          visitor['avatar']!,
                          style: const TextStyle(fontSize: 24),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              visitor['name']!,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Text(
                              visitor['time']!,
                              style: const TextStyle(
                                color: Colors.grey,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          const Text(
                            'Pass',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          Text(
                            visitor['code']!,
                            style: const TextStyle(
                              color: Colors.grey,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          _buildBottomNavigation(context),
        ],
      ),
    );
  }

  Widget _buildBottomNavigation(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1B3124).withValues(alpha: 0.8),
        border: const Border(top: BorderSide(color: Colors.white, width: 0.1)),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(Icons.add_circle, 'Generate', false, () => Navigator.pushNamed(context, '/generate')),
              _buildNavItem(Icons.verified_user, 'Confirm', false, () => Navigator.pushNamed(context, '/confirm')),
              _buildNavItem(Icons.login, 'Entry Log', false, () => Navigator.pushNamed(context, '/entry-log')),
              _buildNavItem(Icons.logout, 'Exit Log', true, () {}),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, bool isActive, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: isActive ? const Color(0xFF38E07B) : Colors.grey,
              size: 24,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                color: isActive ? const Color(0xFF38E07B) : Colors.grey,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
