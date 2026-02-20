import 'package:flutter/material.dart';

class ServiceRequestHistoryScreen extends StatefulWidget {
  const ServiceRequestHistoryScreen({super.key});

  @override
  State<ServiceRequestHistoryScreen> createState() => _ServiceRequestHistoryScreenState();
}

class _ServiceRequestHistoryScreenState extends State<ServiceRequestHistoryScreen> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFCF8F8),
      body: Column(
        children: [
          // Header
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(
                      Icons.arrow_back,
                      color: Color(0xFF1B0E0E),
                      size: 24,
                    ),
                  ),
                  const Expanded(
                    child: Text(
                      'Service History',
                      style: TextStyle(
                        color: Color(0xFF1B0E0E),
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(width: 48),
                ],
              ),
            ),
          ),
          
          // Search bar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
            child: Container(
              height: 48,
              decoration: BoxDecoration(
                color: const Color(0xFFF3E7E7),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.0),
                    child: Icon(
                      Icons.search,
                      color: Color(0xFF994D4D),
                      size: 24,
                    ),
                  ),
                  Expanded(
                    child: TextField(
                      controller: _searchController,
                      decoration: const InputDecoration(
                        hintText: 'Search by service type',
                        hintStyle: TextStyle(
                          color: Color(0xFF994D4D),
                        ),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(vertical: 14),
                      ),
                      style: const TextStyle(
                        color: Color(0xFF1B0E0E),
                        fontSize: 16,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          // Recent Requests section
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Recent Requests',
                style: TextStyle(
                  color: Color(0xFF1B0E0E),
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          
          // Request list
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              children: [
                _buildRequestItem(
                  icon: Icons.home,
                  title: 'Property Verification',
                  status: 'Completed',
                  date: '2024-07-20',
                  statusColor: const Color(0xFF38E07B),
                ),
                _buildRequestItem(
                  icon: Icons.search,
                  title: 'Title Search',
                  status: 'Pending',
                  date: '2024-07-15',
                  statusColor: const Color(0xFFFF9500),
                ),
                _buildRequestItem(
                  icon: Icons.straighten,
                  title: 'Boundary Survey',
                  status: 'Completed',
                  date: '2024-07-10',
                  statusColor: const Color(0xFF38E07B),
                ),
                _buildRequestItem(
                  icon: Icons.description,
                  title: 'Document Review',
                  status: 'In Progress',
                  date: '2024-07-08',
                  statusColor: const Color(0xFF1380EC),
                ),
                _buildRequestItem(
                  icon: Icons.gavel,
                  title: 'Legal Verification',
                  status: 'Completed',
                  date: '2024-07-05',
                  statusColor: const Color(0xFF38E07B),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRequestItem({
    required IconData icon,
    required String title,
    required String status,
    required String date,
    required Color statusColor,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFF3E7E7),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              icon,
              color: const Color(0xFF1B0E0E),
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
                    color: Color(0xFF1B0E0E),
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: statusColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    status,
                    style: TextStyle(
                      color: statusColor,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Text(
            date,
            style: const TextStyle(
              color: Color(0xFF994D4D),
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}
