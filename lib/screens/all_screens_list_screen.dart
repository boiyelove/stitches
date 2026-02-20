import 'package:flutter/material.dart';
import '../widgets/base_safe_area.dart';

class AllScreensListScreen extends StatelessWidget {
  const AllScreensListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> screens = [
      {'name': 'About Screen', 'route': '/about'},
      {'name': 'Help & Support Screen', 'route': '/help-support'},
      {'name': 'Add/Edit Asset Screen', 'route': '/add-edit-asset'},
      {'name': 'Asset List Screen', 'route': '/asset-list'},
      {'name': 'Machine Details 1', 'route': '/machine1'},
      {'name': 'Machine Details 2', 'route': '/machine2'},
      {'name': 'Part Details', 'route': '/part-details'},
      {'name': 'Forgot Password Screen', 'route': '/forgot-password'},
      {'name': 'Login Screen', 'route': '/login'},
      {'name': 'Registration Screen', 'route': '/register'},
      {'name': 'Maintenance Dashboard 1', 'route': '/dashboard1'},
      {'name': 'Maintenance Dashboard 2', 'route': '/dashboard2'},
      {'name': 'Add New Part', 'route': '/add-part'},
      {'name': 'Parts Inventory Dashboard', 'route': '/inventory'},
      {'name': 'Parts Usage Tracker', 'route': '/parts-usage'},
      {'name': 'Supplier Management', 'route': '/suppliers'},
      {'name': 'Maintenance Alerts & Notifications', 'route': '/alerts'},
      {'name': 'Maintenance Calendar Screen', 'route': '/maintenance-calendar'},
      {'name': 'Maintenance History Log', 'route': '/history'},
      {'name': 'New Repair Entry 1', 'route': '/repair1'},
      {'name': 'New Repair Entry 2', 'route': '/repair2'},
      {'name': 'Schedule Maintenance Task', 'route': '/schedule'},
      {'name': 'Initial Setup Guide Screen', 'route': '/initial-setup'},
      {'name': 'Welcome Screen', 'route': '/welcome'},
      {'name': 'Custom Report Builder Screen', 'route': '/custom-report-builder'},
      {'name': 'Inventory Reports', 'route': '/inventory-reports'},
      {'name': 'Maintenance Report', 'route': '/report'},
      {'name': 'Predictive Maintenance Insights', 'route': '/predictive'},
      {'name': 'Notification Settings', 'route': '/notifications'},
      {'name': 'Settings Hub Screen', 'route': '/settings-hub'},
      {'name': 'User Personal Settings', 'route': '/user-settings'},
      {'name': 'Add New User', 'route': '/add-user'},
      {'name': 'Edit User Profile', 'route': '/edit-profile'},
      {'name': 'Role Management', 'route': '/roles'},
      {'name': 'Team Management Screen', 'route': '/team-management'},
      {'name': 'User Activity Log', 'route': '/user-activity'},
      {'name': 'User Management Dashboard', 'route': '/user-management'},
    ];

    return BaseSafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: const Text('All Screens'),
        ),
        body: ListView.builder(
          itemCount: screens.length,
          itemBuilder: (context, index) {
            return ListTile(
              title: Text(screens[index]['name']!),
              onTap: () {
                Navigator.pushNamed(context, screens[index]['route']!);
              },
            );
          },
        ),
      ),
    );
  }
}
