import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'providers/notification_provider.dart';
import 'screens/about_help/about_screen.dart';
import 'screens/about_help/help_support_screen.dart';
import 'screens/all_screens_list_screen.dart';
import 'screens/assets/add_edit_asset_screen.dart';
import 'screens/assets/asset_list_screen.dart';
import 'screens/assets/machine_details_1.dart';
import 'screens/assets/machine_details_2.dart';
import 'screens/assets/part_details.dart';
import 'screens/authentication/forgot_password_screen.dart';
import 'screens/authentication/login_screen.dart';
import 'screens/authentication/registration_screen.dart';
import 'screens/dashboard/maintenance_dashboard_1.dart';
import 'screens/dashboard/maintenance_dashboard_2.dart';
import 'screens/inventory/add_new_part.dart';
import 'screens/inventory/parts_inventory_dashboard.dart';
import 'screens/inventory/parts_usage_tracker.dart';
import 'screens/inventory/supplier_management.dart';
import 'screens/maintenance/maintenance_alerts_notifications.dart';
import 'screens/maintenance/maintenance_calendar_screen.dart';
import 'screens/maintenance/maintenance_history_log.dart';
import 'screens/maintenance/new_repair_entry_1.dart';
import 'screens/maintenance/new_repair_entry_2.dart';
import 'screens/maintenance/schedule_maintenance_task.dart';
import 'screens/onboarding/initial_setup_guide_screen.dart';
import 'screens/onboarding/welcome_screen.dart';
import 'screens/reports/custom_report_builder_screen.dart';
import 'screens/reports/inventory_reports.dart';
import 'screens/reports/maintenance_report.dart';
import 'screens/reports/predictive_maintenance_insights.dart';
import 'screens/settings/notification_settings.dart';
import 'screens/settings/settings_hub_screen.dart';
import 'screens/settings/user_personal_settings.dart';
import 'screens/user_management/add_new_user.dart';
import 'screens/user_management/edit_user_profile.dart';
import 'screens/user_management/role_management.dart';
import 'screens/user_management/team_management_screen.dart';
import 'screens/user_management/user_activity_log.dart';
import 'screens/user_management/user_management_dashboard.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  runApp(const ProviderScope(child: RepairsApp()));
}

class RepairsApp extends ConsumerWidget {
  const RepairsApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.read(notificationInitProvider);

    return MaterialApp(
      title: 'Repairs',
      theme: ThemeData(
        textTheme: GoogleFonts.interTextTheme(),
        scaffoldBackgroundColor: const Color(0xFF111418),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF111418),
          foregroundColor: Colors.white,
        ),
      ),
      home: const LoginScreen(),
      routes: {
        '/login': (context) => const LoginScreen(),
        '/register': (context) => const RegistrationScreen(),
        '/forgot-password': (context) => const ForgotPasswordScreen(),
        '/welcome': (context) => const WelcomeScreen(),
        '/initial-setup': (context) => const InitialSetupGuideScreen(),
        '/asset-list': (context) => const AssetListScreen(),
        '/add-edit-asset': (context) => const AddEditAssetScreen(),
        '/maintenance-calendar': (context) =>
            const MaintenanceCalendarScreen(),
        '/custom-report-builder': (context) =>
            const CustomReportBuilderScreen(),
        '/team-management': (context) => const TeamManagementScreen(),
        '/settings-hub': (context) => const SettingsHubScreen(),
        '/help-support': (context) => const HelpSupportScreen(),
        '/about': (context) => const AboutScreen(),
        '/dashboard1': (context) => const MaintenanceDashboard1(),
        '/dashboard2': (context) => const MaintenanceDashboard2(),
        '/inventory': (context) => const PartsInventoryDashboard(),
        '/machine1': (context) => const MachineDetails1(),
        '/machine2': (context) => const MachineDetails2(),
        '/alerts': (context) => const MaintenanceAlertsNotifications(),
        '/history': (context) => const MaintenanceHistoryLog(),
        '/report': (context) => const MaintenanceReport(),
        '/repair1': (context) => const NewRepairEntry1(),
        '/repair2': (context) => const NewRepairEntry2(),
        '/notifications': (context) => const NotificationSettings(),
        '/part-details': (context) => const PartDetails(),
        '/parts-usage': (context) => const PartsUsageTracker(),
        '/predictive': (context) => const PredictiveMaintenanceInsights(),
        '/roles': (context) => const RoleManagement(),
        '/schedule': (context) => const ScheduleMaintenanceTask(),
        '/suppliers': (context) => const SupplierManagement(),
        '/user-activity': (context) => const UserActivityLog(),
        '/user-management': (context) => const UserManagementDashboard(),
        '/user-settings': (context) => const UserPersonalSettings(),
        '/add-part': (context) => const AddNewPart(),
        '/add-user': (context) => const AddNewUser(),
        '/edit-profile': (context) => const EditUserProfile(),
        '/inventory-reports': (context) => const InventoryReports(),
        '/all-screens': (context) => const AllScreensListScreen(),
      },
    );
  }
}
