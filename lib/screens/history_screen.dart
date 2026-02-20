import 'package:flutter/material.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  String selectedDateFilter = 'Date';
  String selectedProjectFilter = 'Project';
  String selectedClientFilter = 'Client';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFCF8F8),
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back, color: Color(0xFF1B0E0E)),
                  ),
                  const Expanded(
                    child: Text(
                      'History',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Color(0xFF1B0E0E),
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(width: 48),
                ],
              ),
            ),

            // Filter Buttons
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _buildFilterButton('Date', selectedDateFilter),
                    const SizedBox(width: 12),
                    _buildFilterButton('Project', selectedProjectFilter),
                    const SizedBox(width: 12),
                    _buildFilterButton('Client', selectedClientFilter),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // History List
            Expanded(
              child: ListView(
                children: [
                  _buildHistorySection('Today'),
                  _buildHistoryItem(
                    'Website Redesign',
                    'Tech Solutions Inc.',
                    '2h 30m',
                    '09:00 - 11:30',
                  ),
                  _buildHistoryItem(
                    'Mobile App Development',
                    'StartupXYZ',
                    '1h 45m',
                    '14:00 - 15:45',
                  ),
                  
                  _buildHistorySection('Yesterday'),
                  _buildHistoryItem(
                    'Database Migration',
                    'Enterprise Corp',
                    '4h 15m',
                    '09:00 - 13:15',
                  ),
                  _buildHistoryItem(
                    'API Integration',
                    'E-commerce Ltd',
                    '3h 20m',
                    '14:30 - 17:50',
                  ),
                  
                  _buildHistorySection('This Week'),
                  _buildHistoryItem(
                    'UI/UX Design',
                    'Creative Agency',
                    '6h 10m',
                    'Mon, 09:00 - 15:10',
                  ),
                  _buildHistoryItem(
                    'Quality Assurance',
                    'Software House',
                    '5h 45m',
                    'Tue, 10:00 - 15:45',
                  ),
                  _buildHistoryItem(
                    'DevOps Setup',
                    'Cloud Services',
                    '7h 30m',
                    'Wed, 08:30 - 16:00',
                  ),
                  _buildHistoryItem(
                    'Code Review',
                    'Development Team',
                    '2h 15m',
                    'Thu, 13:00 - 15:15',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterButton(String label, String selectedValue) {
    return Container(
      height: 32,
      decoration: BoxDecoration(
        color: const Color(0xFFF3E7E8),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 16),
            child: Text(
              label,
              style: const TextStyle(
                color: Color(0xFF1B0E0E),
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          const Padding(
            padding: EdgeInsets.only(left: 8, right: 8),
            child: Icon(
              Icons.keyboard_arrow_down,
              color: Color(0xFF1B0E0E),
              size: 20,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHistorySection(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
      child: Text(
        title,
        style: const TextStyle(
          color: Color(0xFF1B0E0E),
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildHistoryItem(String project, String client, String duration, String time) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: const Color(0xFFF3E7E8),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(
              Icons.work_outline,
              color: Color(0xFF1B0E0E),
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  project,
                  style: const TextStyle(
                    color: Color(0xFF1B0E0E),
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  client,
                  style: const TextStyle(
                    color: Color(0xFF994D51),
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  time,
                  style: const TextStyle(
                    color: Color(0xFF994D51),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          Text(
            duration,
            style: const TextStyle(
              color: Color(0xFF1B0E0E),
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
