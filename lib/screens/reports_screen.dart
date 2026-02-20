import 'package:flutter/material.dart';

class ReportsScreen extends StatefulWidget {
  const ReportsScreen({super.key});

  @override
  State<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends State<ReportsScreen> {
  bool showSummary = true;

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
                      'Reports',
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

            // Toggle Buttons
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Container(
                height: 40,
                decoration: BoxDecoration(
                  color: const Color(0xFFF3E7E8),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() => showSummary = true),
                        child: Container(
                          margin: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: showSummary ? const Color(0xFFFCF8F8) : Colors.transparent,
                            borderRadius: BorderRadius.circular(6),
                            boxShadow: showSummary ? [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.1),
                                blurRadius: 4,
                              ),
                            ] : null,
                          ),
                          child: Center(
                            child: Text(
                              'Summary',
                              style: TextStyle(
                                color: showSummary ? const Color(0xFF1B0E0E) : const Color(0xFF994D51),
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() => showSummary = false),
                        child: Container(
                          margin: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: !showSummary ? const Color(0xFFFCF8F8) : Colors.transparent,
                            borderRadius: BorderRadius.circular(6),
                            boxShadow: !showSummary ? [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.1),
                                blurRadius: 4,
                              ),
                            ] : null,
                          ),
                          child: Center(
                            child: Text(
                              'Detailed',
                              style: TextStyle(
                                color: !showSummary ? const Color(0xFF1B0E0E) : const Color(0xFF994D51),
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            Expanded(
              child: SingleChildScrollView(
                child: showSummary ? _buildSummaryView() : _buildDetailedView(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryView() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        children: [
          // Project Breakdown Card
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
                  'Project Breakdown',
                  style: TextStyle(
                    color: Color(0xFF1B0E0E),
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  '45h',
                  style: TextStyle(
                    color: Color(0xFF1B0E0E),
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                _buildProgressBar('Website Redesign', 0.4, const Color(0xFFEA2A33)),
                const SizedBox(height: 8),
                _buildProgressBar('Mobile App', 0.3, const Color(0xFF994D51)),
                const SizedBox(height: 8),
                _buildProgressBar('Database Migration', 0.2, const Color(0xFFF3E7E8)),
                const SizedBox(height: 8),
                _buildProgressBar('Others', 0.1, const Color(0xFFE7D0D1)),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Statistics Cards
          Row(
            children: [
              Expanded(
                child: _buildStatCard('Total Hours', '98h 30m'),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildStatCard('This Week', '32h 15m'),
              ),
            ],
          ),

          const SizedBox(height: 16),

          Row(
            children: [
              Expanded(
                child: _buildStatCard('Avg/Day', '6h 45m'),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildStatCard('Projects', '8'),
              ),
            ],
          ),

          const SizedBox(height: 24),

          // Top Projects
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
                  'Top Projects This Month',
                  style: TextStyle(
                    color: Color(0xFF1B0E0E),
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 16),
                _buildTopProjectItem('Website Redesign', '24h 30m', '35%'),
                _buildTopProjectItem('Mobile App Development', '18h 45m', '27%'),
                _buildTopProjectItem('Database Migration', '12h 15m', '18%'),
                _buildTopProjectItem('API Integration', '8h 20m', '12%'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailedView() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        children: [
          _buildDetailedSection('This Week', [
            {'project': 'Website Redesign', 'hours': '12h 30m', 'days': '5 days'},
            {'project': 'Mobile App Development', 'hours': '8h 45m', 'days': '3 days'},
            {'project': 'Database Migration', 'hours': '6h 15m', 'days': '2 days'},
          ]),
          const SizedBox(height: 24),
          _buildDetailedSection('Last Week', [
            {'project': 'API Integration', 'hours': '15h 20m', 'days': '4 days'},
            {'project': 'UI/UX Design', 'hours': '10h 10m', 'days': '3 days'},
            {'project': 'Quality Assurance', 'hours': '8h 45m', 'days': '2 days'},
          ]),
        ],
      ),
    );
  }

  Widget _buildProgressBar(String label, double progress, Color color) {
    return Row(
      children: [
        Expanded(
          flex: 2,
          child: Text(
            label,
            style: const TextStyle(
              color: Color(0xFF994D51),
              fontSize: 14,
            ),
          ),
        ),
        Expanded(
          flex: 3,
          child: Container(
            height: 8,
            decoration: BoxDecoration(
              color: const Color(0xFFF3E7E8),
              borderRadius: BorderRadius.circular(4),
            ),
            child: FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: progress,
              child: Container(
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard(String title, String value) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFE7D0D1)),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Color(0xFF1B0E0E),
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              color: Color(0xFF1B0E0E),
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTopProjectItem(String project, String hours, String percentage) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              project,
              style: const TextStyle(
                color: Color(0xFF1B0E0E),
                fontSize: 14,
              ),
            ),
          ),
          Text(
            hours,
            style: const TextStyle(
              color: Color(0xFF994D51),
              fontSize: 14,
            ),
          ),
          const SizedBox(width: 8),
          Text(
            percentage,
            style: const TextStyle(
              color: Color(0xFF1B0E0E),
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailedSection(String title, List<Map<String, String>> items) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFE7D0D1)),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Color(0xFF1B0E0E),
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          ...items.map((item) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item['project']!,
                        style: const TextStyle(
                          color: Color(0xFF1B0E0E),
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        item['days']!,
                        style: const TextStyle(
                          color: Color(0xFF994D51),
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  item['hours']!,
                  style: const TextStyle(
                    color: Color(0xFF1B0E0E),
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          )),
        ],
      ),
    );
  }
}
