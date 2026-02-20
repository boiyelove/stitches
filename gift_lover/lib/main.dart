import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/delivery_information_screen.dart';
import 'screens/gift_reveal_screen.dart';
import 'screens/gift_search_screen.dart';
import 'screens/invite_acceptance_screen.dart';
import 'screens/payment_checkout_screen.dart';
import 'screens/gift_tracking_screen.dart';
import 'screens/profile_management_screen.dart';
import 'screens/faq_help_screen.dart';
import 'screens/payment_methods_screen.dart';
import 'screens/transaction_history_screen.dart';
import 'screens/gift_preferences_screen.dart';
import 'screens/budget_notifications_screen.dart';
import 'screens/card_showcase_screen.dart';
import 'screens/card_customization_screen.dart';

void main() {
  runApp(const GiftLoverApp());
}

class GiftLoverApp extends StatelessWidget {
  const GiftLoverApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gift Lover',
      theme: ThemeData(
        textTheme: GoogleFonts.splineSansTextTheme(),
        primarySwatch: Colors.green,
        scaffoldBackgroundColor: const Color(0xFFF8FBFA),
      ),
      home: const HomeScreen(),
      routes: {
        '/delivery-info': (context) => const DeliveryInformationScreen(),
        '/gift-reveal': (context) => const GiftRevealScreen(),
        '/gift-search': (context) => const GiftSearchScreen(),
        '/invite-acceptance': (context) => const InviteAcceptanceScreen(),
        '/payment-checkout': (context) => const PaymentCheckoutScreen(),
        '/gift-tracking': (context) => const GiftTrackingScreen(),
        '/profile': (context) => const ProfileManagementScreen(),
        '/faq': (context) => const FaqHelpScreen(),
        '/payment-methods': (context) => const PaymentMethodsScreen(),
        '/transaction-history': (context) => const TransactionHistoryScreen(),
        '/gift-preferences': (context) => const GiftPreferencesScreen(),
        '/budget-notifications': (context) => const BudgetNotificationsScreen(),
        '/card-showcase': (context) => const CardShowcaseScreen(),
        '/card-customization': (context) => const CardCustomizationScreen(),
      },
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gift Lover'),
        backgroundColor: const Color(0xFF38E07B),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildScreenTile(context, 'Delivery Information', '/delivery-info'),
          _buildScreenTile(context, 'Gift Reveal', '/gift-reveal'),
          _buildScreenTile(context, 'Gift Search & Selection', '/gift-search'),
          _buildScreenTile(context, 'Invite Acceptance', '/invite-acceptance'),
          _buildScreenTile(context, 'Payment & Checkout', '/payment-checkout'),
          _buildScreenTile(context, 'Gift Tracking', '/gift-tracking'),
          _buildScreenTile(context, 'Profile Management', '/profile'),
          _buildScreenTile(context, 'FAQ & Help', '/faq'),
          _buildScreenTile(context, 'Payment Methods', '/payment-methods'),
          _buildScreenTile(context, 'Transaction History', '/transaction-history'),
          _buildScreenTile(context, 'Gift Preferences', '/gift-preferences'),
          _buildScreenTile(context, 'Budget Notifications', '/budget-notifications'),
          _buildScreenTile(context, 'Card Showcase', '/card-showcase'),
          _buildScreenTile(context, 'Card Customization', '/card-customization'),
        ],
      ),
    );
  }

  Widget _buildScreenTile(BuildContext context, String title, String route) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        title: Text(title),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: () => Navigator.pushNamed(context, route),
      ),
    );
  }
}
