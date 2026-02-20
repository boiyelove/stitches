import 'package:flutter/material.dart';
import 'clients_screen.dart';
import 'project_detail_screen.dart';

class ProjectsScreen extends StatelessWidget {
  const ProjectsScreen({super.key});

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
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const ClientsScreen()),
                      );
                    },
                    icon: const Icon(Icons.people, color: Color(0xFF1B0E0E)),
                  ),
                  const Text(
                    'Projects',
                    style: TextStyle(
                      color: Color(0xFF1B0E0E),
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      // Add new project functionality
                    },
                    icon: const Icon(Icons.add, color: Color(0xFF1B0E0E)),
                  ),
                ],
              ),
            ),

            Expanded(
              child: ListView(
                children: [
                  _buildProjectItem(
                    context,
                    'Website Redesign',
                    'Client: Tech Solutions Inc.',
                    '24h 30m',
                  ),
                  _buildProjectItem(
                    context,
                    'Mobile App Development',
                    'Client: StartupXYZ',
                    '18h 45m',
                  ),
                  _buildProjectItem(
                    context,
                    'Database Migration',
                    'Client: Enterprise Corp',
                    '12h 15m',
                  ),
                  _buildProjectItem(
                    context,
                    'API Integration',
                    'Client: E-commerce Ltd',
                    '8h 20m',
                  ),
                  _buildProjectItem(
                    context,
                    'UI/UX Design',
                    'Client: Creative Agency',
                    '15h 10m',
                  ),
                  _buildProjectItem(
                    context,
                    'Quality Assurance',
                    'Client: Software House',
                    '6h 45m',
                  ),
                  _buildProjectItem(
                    context,
                    'DevOps Setup',
                    'Client: Cloud Services',
                    '9h 30m',
                  ),
                  _buildProjectItem(
                    context,
                    'Code Review',
                    'Client: Development Team',
                    '4h 15m',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProjectItem(BuildContext context, String title, String client, String totalTime) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProjectDetailScreen(
              projectName: title,
              clientName: client,
              totalTime: totalTime,
            ),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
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
                  Text(
                    client,
                    style: const TextStyle(
                      color: Color(0xFF994D51),
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            Row(
              children: [
                Text(
                  totalTime,
                  style: const TextStyle(
                    color: Color(0xFF1B0E0E),
                    fontSize: 16,
                  ),
                ),
                const SizedBox(width: 8),
                const Icon(
                  Icons.chevron_right,
                  color: Color(0xFF994D51),
                  size: 20,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
