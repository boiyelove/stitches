import 'package:flutter/material.dart';

class ReviewServiceDetailsScreen extends StatelessWidget {
  const ReviewServiceDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FBFA),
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
                      color: Color(0xFF0E1A13),
                      size: 24,
                    ),
                  ),
                  const Expanded(
                    child: Text(
                      'Review Service Details',
                      style: TextStyle(
                        color: Color(0xFF0E1A13),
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
          
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Service Information
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
                    child: Text(
                      'Service Information',
                      style: TextStyle(
                        color: Color(0xFF0E1A13),
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  
                  _buildServiceDetailItem(
                    icon: Icons.location_on,
                    title: 'State',
                    value: 'California',
                    onEdit: () {},
                  ),
                  _buildServiceDetailItem(
                    icon: Icons.search,
                    title: 'Service Type',
                    value: 'Title Search',
                    onEdit: () {},
                  ),
                  _buildServiceDetailItem(
                    icon: Icons.local_offer,
                    title: 'Service Tag',
                    value: '123 Main St, Anytown, CA 91234',
                    onEdit: () {},
                  ),
                  _buildServiceDetailItem(
                    icon: Icons.description,
                    title: 'Documents Required',
                    value: 'Property Deed, Survey Report',
                    onEdit: () {},
                  ),
                  _buildServiceDetailItem(
                    icon: Icons.schedule,
                    title: 'Estimated Completion',
                    value: '3-5 business days',
                    onEdit: () {},
                  ),
                  _buildServiceDetailItem(
                    icon: Icons.attach_money,
                    title: 'Service Fee',
                    value: '\$299.00',
                    onEdit: () {},
                  ),
                  
                  const SizedBox(height: 32),
                  
                  // Additional Notes section
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
                    child: Text(
                      'Additional Notes',
                      style: TextStyle(
                        color: Color(0xFF0E1A13),
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Container(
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
                      child: const TextField(
                        maxLines: 4,
                        decoration: InputDecoration(
                          hintText: 'Add any special instructions or notes for this service...',
                          hintStyle: TextStyle(
                            color: Color(0xFF51946C),
                          ),
                          border: InputBorder.none,
                        ),
                        style: TextStyle(
                          color: Color(0xFF0E1A13),
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
          
          // Confirm button
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Service details confirmed'),
                      backgroundColor: Color(0xFF38E07B),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF38E07B),
                  foregroundColor: const Color(0xFF0E1A13),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  'Confirm Service Details',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildServiceDetailItem({
    required IconData icon,
    required String title,
    required String value,
    required VoidCallback onEdit,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFE8F2EC),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              icon,
              color: const Color(0xFF0E1A13),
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
                    color: Color(0xFF0E1A13),
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: const TextStyle(
                    color: Color(0xFF51946C),
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: onEdit,
            icon: const Icon(
              Icons.edit,
              color: Color(0xFF0E1A13),
              size: 20,
            ),
          ),
        ],
      ),
    );
  }
}
