import 'package:flutter/material.dart';

class ProjectDetailScreen extends StatelessWidget {
  final String projectName;
  final String clientName;
  final String totalTime;

  const ProjectDetailScreen({
    super.key,
    required this.projectName,
    required this.clientName,
    required this.totalTime,
  });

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
                  Expanded(
                    child: Text(
                      projectName,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Color(0xFF1B0E0E),
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      // Edit project functionality
                    },
                    icon: const Icon(Icons.edit, color: Color(0xFF1B0E0E)),
                  ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Project Info Card
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          border: Border.all(color: const Color(0xFFE7D0D1)),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Project Information',
                              style: TextStyle(
                                color: Color(0xFF1B0E0E),
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 16),
                            _buildInfoRow('Client', clientName),
                            const SizedBox(height: 12),
                            _buildInfoRow('Total Time', totalTime),
                            const SizedBox(height: 12),
                            _buildInfoRow('Status', 'Active'),
                            const SizedBox(height: 12),
                            _buildInfoRow('Start Date', 'Sep 1, 2024'),
                          ],
                        ),
                      ),

                      const SizedBox(height: 24),

                      // Time Breakdown
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          border: Border.all(color: const Color(0xFFE7D0D1)),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Time Breakdown',
                              style: TextStyle(
                                color: Color(0xFF1B0E0E),
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 16),
                            _buildTimeBreakdownItem('This Week', '8h 30m'),
                            _buildTimeBreakdownItem('Last Week', '12h 15m'),
                            _buildTimeBreakdownItem('This Month', totalTime),
                          ],
                        ),
                      ),

                      const SizedBox(height: 24),

                      // Recent Sessions
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          border: Border.all(color: const Color(0xFFE7D0D1)),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Recent Sessions',
                              style: TextStyle(
                                color: Color(0xFF1B0E0E),
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 16),
                            _buildSessionItem('Today', '2h 30m', '09:00 - 11:30'),
                            _buildSessionItem('Yesterday', '3h 15m', '14:00 - 17:15'),
                            _buildSessionItem('Sep 10', '4h 00m', '09:00 - 13:00'),
                          ],
                        ),
                      ),

                      const SizedBox(height: 24),

                      // Action Buttons
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () {
                                // Start timer for this project
                                Navigator.pop(context);
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFFEA2A33),
                                foregroundColor: const Color(0xFFFCF8F8),
                                minimumSize: const Size(0, 48),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              child: const Text(
                                'Start Timer',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () {
                                // View full history
                              },
                              style: OutlinedButton.styleFrom(
                                foregroundColor: const Color(0xFF1B0E0E),
                                side: const BorderSide(color: Color(0xFFE7D0D1)),
                                minimumSize: const Size(0, 48),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              child: const Text(
                                'View History',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 32),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Color(0xFF994D51),
            fontSize: 16,
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            color: Color(0xFF1B0E0E),
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildTimeBreakdownItem(String period, String time) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            period,
            style: const TextStyle(
              color: Color(0xFF1B0E0E),
              fontSize: 16,
            ),
          ),
          Text(
            time,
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

  Widget _buildSessionItem(String date, String duration, String time) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  date,
                  style: const TextStyle(
                    color: Color(0xFF1B0E0E),
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  time,
                  style: const TextStyle(
                    color: Color(0xFF994D51),
                    fontSize: 14,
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
