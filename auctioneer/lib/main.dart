import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'screens/splash_screen.dart';
import 'screens/login_screen.dart';
import 'screens/register_screen.dart';
import 'screens/forgot_password_screen.dart';
import 'screens/home_screen.dart';
import 'screens/my_auctions_screen.dart';
import 'screens/auction_detail_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/edit_profile_screen.dart';
import 'screens/list_item_screen.dart';
import 'screens/edit_auction_screen.dart';
import 'screens/search_screen.dart';
import 'screens/notifications_settings_screen.dart';
import 'screens/privacy_settings_screen.dart';
import 'screens/security_settings_screen.dart';
import 'screens/help_screen.dart';
import 'screens/notifications_screen.dart';
import 'screens/watchlist_screen.dart';
import 'screens/payment_screen.dart';
import 'screens/order_success_screen.dart';

void main() {
  runApp(const ProviderScope(child: AuctioneerApp()));
}

class AuctioneerApp extends StatelessWidget {
  const AuctioneerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Auctioneer',
      theme: ThemeData(
        primarySwatch: Colors.red,
        fontFamily: 'Plus Jakarta Sans',
        pageTransitionsTheme: const PageTransitionsTheme(
          builders: {
            TargetPlatform.android: CupertinoPageTransitionsBuilder(),
            TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
          },
        ),
      ),
      home: const SplashScreen(),
      routes: {
        '/login': (context) => const LoginScreen(),
        '/register': (context) => const RegisterScreen(),
        '/forgot-password': (context) => const ForgotPasswordScreen(),
        '/home': (context) => const HomeScreen(),
        '/search': (context) => const SearchScreen(),
        '/my-auctions': (context) => const MyAuctionsScreen(),
        '/auction-detail': (context) => const AuctionDetailScreen(),
        '/profile': (context) => const ProfileScreen(),
        '/edit-profile': (context) => const EditProfileScreen(),
        '/list-item': (context) => const ListItemScreen(),
        '/edit-auction': (context) => const EditAuctionScreen(),
        '/notifications-settings': (context) => const NotificationsSettingsScreen(),
        '/privacy-settings': (context) => const PrivacySettingsScreen(),
        '/security-settings': (context) => const SecuritySettingsScreen(),
        '/help': (context) => const HelpScreen(),
        '/notifications': (context) => const NotificationsScreen(),
        '/watchlist': (context) => const WatchlistScreen(),
        '/payment': (context) => const PaymentScreen(),
        '/order-success': (context) => const OrderSuccessScreen(),
      },
    );
  }
}

