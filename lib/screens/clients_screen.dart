import 'package:flutter/material.dart';

class ClientsScreen extends StatelessWidget {
  const ClientsScreen({super.key});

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
                      'Clients',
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

            // Clients Section Title
            const Padding(
              padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Clients',
                  style: TextStyle(
                    color: Color(0xFF1B0E0E),
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            Expanded(
              child: ListView(
                children: [
                  _buildClientItem('Acme Corp', '2 projects'),
                  _buildClientItem('Tech Solutions Inc.', '3 projects'),
                  _buildClientItem('StartupXYZ', '1 project'),
                  _buildClientItem('Enterprise Corp', '4 projects'),
                  _buildClientItem('E-commerce Ltd', '2 projects'),
                  _buildClientItem('Creative Agency', '1 project'),
                  _buildClientItem('Software House', '3 projects'),
                  _buildClientItem('Cloud Services', '2 projects'),
                  _buildClientItem('Development Team', '1 project'),
                  _buildClientItem('Digital Marketing Co.', '2 projects'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildClientItem(String clientName, String projectCount) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: const Color(0xFFF3E7E8),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(
              Icons.business,
              color: Color(0xFF1B0E0E),
              size: 24,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  clientName,
                  style: const TextStyle(
                    color: Color(0xFF1B0E0E),
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  projectCount,
                  style: const TextStyle(
                    color: Color(0xFF994D51),
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
