import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../config/app_theme.dart';
import '../providers/accounts_provider.dart';
import '../models/twitter_account.dart';
import 'dart:math';

class AccountBadge extends ConsumerWidget {
  const AccountBadge({super.key});

  Color _generateColorFromUsername(String username) {
    final hash = username.hashCode;
    final random = Random(hash);
    return Color.fromRGBO(
      random.nextInt(200) + 55,
      random.nextInt(200) + 55,
      random.nextInt(200) + 55,
      1,
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activeAccount = ref.watch(activeAccountProvider);
    final accountsAsync = ref.watch(accountsProvider);

    return accountsAsync.when(
      data: (accounts) {
        if (accounts.isEmpty) return const SizedBox.shrink();
        
        final account = activeAccount ?? accounts.first;
        final color = _generateColorFromUsername(account.username);
        
        return GestureDetector(
          onTap: () => _showAccountSwitcher(context, ref, accounts, account),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.cardBackground,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: color, width: 2),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircleAvatar(
                  radius: 12,
                  backgroundColor: color,
                  child: Text(
                    account.username[0].toUpperCase(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  '@${account.username}',
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(width: 4),
                const Icon(
                  Icons.keyboard_arrow_down,
                  color: AppColors.textSecondary,
                  size: 16,
                ),
              ],
            ),
          ),
        );
      },
      loading: () => const SizedBox(width: 100, height: 32),
      error: (_, __) => const SizedBox.shrink(),
    );
  }

  void _showAccountSwitcher(
    BuildContext context,
    WidgetRef ref,
    List<TwitterAccount> accounts,
    TwitterAccount activeAccount,
  ) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.cardBackground,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => AccountSwitcher(
        accounts: accounts,
        activeAccount: activeAccount,
      ),
    );
  }
}

class AccountSwitcher extends ConsumerWidget {
  final List<TwitterAccount> accounts;
  final TwitterAccount activeAccount;

  const AccountSwitcher({
    super.key,
    required this.accounts,
    required this.activeAccount,
  });

  Color _generateColorFromUsername(String username) {
    final hash = username.hashCode;
    final random = Random(hash);
    return Color.fromRGBO(
      random.nextInt(200) + 55,
      random.nextInt(200) + 55,
      random.nextInt(200) + 55,
      1,
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Switch Account',
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          ...accounts.map((account) {
            final isActive = account.id == activeAccount.id;
            final color = _generateColorFromUsername(account.username);
            
            return ListTile(
              leading: CircleAvatar(
                backgroundColor: color,
                child: Text(
                  account.username[0].toUpperCase(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              title: Text(
                '@${account.username}',
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w500,
                ),
              ),
              trailing: isActive
                  ? const Icon(Icons.check_circle, color: AppColors.primary)
                  : null,
              onTap: () {
                ref.read(activeAccountProvider.notifier).setActiveAccount(account);
                Navigator.pop(context);
              },
            );
          }),
        ],
      ),
    );
  }
}
