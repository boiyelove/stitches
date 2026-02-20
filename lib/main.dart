import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/theme/app_theme.dart';
import 'core/utils/logger.dart';
import 'features/auth/login_screen.dart';
import 'features/auth/auth_service.dart';
import 'screens/welcome_screen.dart';
import 'screens/submit_case_screen.dart';
import 'screens/case_conversation_screen.dart';
import 'screens/case_tracking_screen.dart';
import 'screens/lawyer_profile_screen.dart';
import 'screens/lawyer_dashboard_screen.dart';
import 'screens/client_case_list_screen.dart';
import 'screens/case_transfer_request_screen.dart';
import 'screens/notification_screen.dart';
import 'screens/document_upload_screen.dart';
import 'screens/search_screen.dart';
import 'screens/filter_screen.dart';

void main() {
  Logger.info('App starting...');
  
  runApp(
    const ProviderScope(
      child: LegalVillageApp(),
    ),
  );
}

class LegalVillageApp extends ConsumerWidget {
  const LegalVillageApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authStateProvider);

    return MaterialApp(
      title: 'Legal Village',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.light,
      debugShowCheckedModeBanner: false,
      home: authState == null ? const LoginScreen() : const WelcomeScreen(),
      routes: {
        '/welcome': (context) => const WelcomeScreen(),
        '/submit-case': (context) => const SubmitCaseScreen(),
        '/case-conversation': (context) => const CaseConversationScreen(),
        '/case-tracking': (context) => const CaseTrackingScreen(),
        '/lawyer-profile': (context) => const LawyerProfileScreen(),
        '/lawyer-dashboard': (context) => const LawyerDashboardScreen(),
        '/client-case-list': (context) => const ClientCaseListScreen(),
        '/case-transfer-request': (context) => const CaseTransferRequestScreen(),
        '/notifications': (context) => const NotificationScreen(),
        '/search': (context) => const SearchScreen(),
        '/filter': (context) => const FilterScreen(),
      },
      onGenerateRoute: (settings) {
        if (settings.name == '/documents') {
          final caseId = settings.arguments as String;
          return MaterialPageRoute(
            builder: (context) => DocumentUploadScreen(caseId: caseId),
          );
        }
        return null;
      },
    );
  }
}
