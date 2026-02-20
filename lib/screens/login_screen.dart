import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/auth_provider.dart';
import '../config/app_theme.dart';
import '../widgets/app_button.dart';
import 'dashboard_screen.dart';

class LoginScreen extends ConsumerWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);

    ref.listen(authProvider, (previous, next) {
      next.whenData((isAuthenticated) {
        if (isAuthenticated && context.mounted) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const DashboardScreen()),
          );
        }
      });
    });

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: AppColors.primary,
                  ),
                  child: const Icon(
                    Icons.calendar_today,
                    size: 40,
                    color: AppColors.background,
                  ),
                ),
                const SizedBox(height: 32),
                Text('Tweet Pro', style: AppTextStyles.heading.copyWith(fontSize: 32)),
                const SizedBox(height: 8),
                Text('Schedule your tweets with ease', style: AppTextStyles.bodySecondary),
                const SizedBox(height: 48),
                
                authState.when(
                  data: (_) => Column(
                    children: [
                      AppButton(
                        text: 'Sign in with Twitter',
                        onPressed: () async {
                          await ref.read(authProvider.notifier).loginWithTwitter();
                        },
                      ),
                      const SizedBox(height: 16),
                      TextButton(
                        onPressed: () async {
                          await ref.read(authProvider.notifier).loginManually(
                            username: 'Demo User',
                            handle: '@demouser',
                          );
                        },
                        child: Text(
                          'Skip Login (Demo Mode)',
                          style: AppTextStyles.caption.copyWith(color: AppColors.primary),
                        ),
                      ),
                    ],
                  ),
                  loading: () => const CircularProgressIndicator(color: AppColors.primary),
                  error: (error, _) => Column(
                    children: [
                      Text(
                        'Error: ${error.toString()}',
                        style: AppTextStyles.body.copyWith(color: AppColors.error),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 16),
                      AppButton(
                        text: 'Retry',
                        onPressed: () async {
                          await ref.read(authProvider.notifier).loginWithTwitter();
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
