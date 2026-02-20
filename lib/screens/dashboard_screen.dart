import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../config/app_theme.dart';
import 'package:intl/intl.dart';
import '../providers/tweet_provider.dart';
import '../providers/accounts_provider.dart';
import '../providers/analytics_provider.dart';
import '../providers/draft_provider.dart';
import '../widgets/loading_widget.dart';
import '../widgets/error_widget.dart' as custom;
import '../widgets/empty_state_widget.dart';
import '../widgets/account_badge.dart';
import 'tweet_composer_screen.dart';
import 'settings_screen.dart';

class DashboardScreen extends ConsumerStatefulWidget {
  const DashboardScreen({super.key});

  @override
  ConsumerState<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends ConsumerState<DashboardScreen> {
  int _selectedTab = 0;

  void _exportAnalytics() {
    // TODO: Implement screenshot export
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Analytics export coming soon')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(16, 40, 16, 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const AccountBadge(),
                const Expanded(
                  child: Text(
                    'Dashboard',
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                IconButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const TweetComposerScreen()),
                    );
                  },
                  icon: const Icon(Icons.add, color: AppColors.textPrimary, size: 24),
                ),
              ],
            ),
          ),
          
          Container(
            decoration: const BoxDecoration(
              border: Border(bottom: BorderSide(color: AppColors.border)),
            ),
            child: Row(
              children: [
                _buildTab('Calendar', 0),
                _buildTab('Drafts', 1),
                _buildTab('Analytics', 2),
              ],
            ),
          ),
          
          Expanded(
            child: IndexedStack(
              index: _selectedTab,
              children: [
                _buildCalendarTab(),
                _buildDraftsTab(),
                _buildAnalyticsTab(),
              ],
            ),
          ),
        ],
      ),
      
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Color(0xFF1C2620),
          border: Border(top: BorderSide(color: AppColors.secondary)),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildNavItem(Icons.home, 'Home', true),
                _buildNavItem(Icons.people, 'Accounts', false),
                _buildNavItem(Icons.settings, 'Settings', false, onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const SettingsScreen()),
                  );
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTab(String title, int index) {
    final isSelected = _selectedTab == index;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            _selectedTab = index;
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: isSelected ? AppColors.primary : Colors.transparent,
                width: 2,
              ),
            ),
          ),
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: isSelected ? AppColors.textPrimary : AppColors.textSecondary,
              fontSize: 14,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCalendarTab() {
    final activeAccount = ref.watch(activeAccountProvider);
    final accountId = activeAccount?.id ?? 1;
    final tweetsAsync = ref.watch(tweetsProvider(accountId: accountId));

    return tweetsAsync.when(
      data: (tweets) {
        final scheduledTweets = tweets.where((t) => t.status == 'scheduled').toList();
        
        if (scheduledTweets.isEmpty) {
          return EmptyStateWidget(
            icon: Icons.calendar_today,
            message: 'No scheduled tweets',
            actionText: 'Create Tweet',
            onAction: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const TweetComposerScreen()),
              );
            },
          );
        }
        
        return RefreshIndicator(
          onRefresh: () async {
            ref.invalidate(tweetsProvider(accountId: accountId));
            await ref.read(tweetsProvider(accountId: accountId).future);
          },
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: scheduledTweets.length,
            itemBuilder: (context, index) {
              final tweet = scheduledTweets[index];
              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.border),
                  borderRadius: BorderRadius.circular(12),
                  color: AppColors.cardBackground,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: AppColors.primary,
                          ),
                          child: const Icon(Icons.schedule, color: Color(0xFF38E07B), size: 24),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                activeAccount?.username ?? 'User',
                                style: const TextStyle(
                                  color: AppColors.textPrimary,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              Text(
                                DateFormat('MMM d, h:mm a').format(tweet.scheduledTime!),
                                style: const TextStyle(
                                  color: Color(0xFF9EB7A8),
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      tweet.content,
                      style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        );
      },
      loading: () => const LoadingWidget(message: 'Loading tweets...'),
      error: (error, _) => custom.ErrorWidget(
        message: 'Error loading tweets',
        onRetry: () {
          ref.invalidate(tweetsProvider(accountId: accountId));
        },
      ),
    );
  }

  Widget _buildDraftsTab() {
    final drafts = ref.watch(draftsProvider);

    if (drafts.isEmpty) {
      return const EmptyStateWidget(
        icon: Icons.drafts,
        message: 'No drafts yet',
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: drafts.length,
      itemBuilder: (context, index) {
        final draft = drafts[index];
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.border),
            borderRadius: BorderRadius.circular(12),
            color: AppColors.cardBackground,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: AppColors.primary,
                    ),
                    child: const Icon(Icons.person, color: Color(0xFF111714)),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Text(
                      'Draft',
                      style: TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      ref.read(draftsProvider.notifier).removeDraft(index);
                    },
                    icon: const Icon(Icons.delete, color: Color(0xFF9EB7A8)),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                draft.content,
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildAnalyticsTab() {
    final summaryAsync = ref.watch(analyticsSummaryProviderProvider);

    return summaryAsync.when(
      data: (summary) {
        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Engagement Rate Card (Prominent)
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppColors.primary, Color(0xFF1565C0)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Engagement Rate',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${summary.engagementRate.toStringAsFixed(2)}%',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(
                          summary.weekOverWeekChange >= 0 ? Icons.trending_up : Icons.trending_down,
                          color: summary.weekOverWeekChange >= 0 ? Colors.greenAccent : Colors.redAccent,
                          size: 20,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '${summary.weekOverWeekChange >= 0 ? '+' : ''}${summary.weekOverWeekChange.toStringAsFixed(1)}% vs last week',
                          style: TextStyle(
                            color: summary.weekOverWeekChange >= 0 ? Colors.greenAccent : Colors.redAccent,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              
              // Metrics Grid
              Row(
                children: [
                  Expanded(
                    child: _buildMetricCard('Tweets', '${summary.totalTweets}', ''),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildMetricCard('Impressions', '${summary.totalImpressions}', ''),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: _buildMetricCard('Likes', '${summary.totalLikes}', ''),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildMetricCard('Retweets', '${summary.totalRetweets}', ''),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              
              // Insights Panel
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Insights',
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.share, color: AppColors.primary),
                    onPressed: () => _exportAnalytics(),
                    tooltip: 'Export Analytics',
                  ),
                ],
              ),
              const SizedBox(height: 12),
              ...summary.insights.map((insight) => Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.cardBackground,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: AppColors.border),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.lightbulb_outline, color: AppColors.primary, size: 20),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        insight,
                        style: const TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),
              )),
            ],
          ),
        );
      },
      loading: () => const LoadingWidget(message: 'Loading analytics...'),
      error: (error, _) => custom.ErrorWidget(
        message: 'Error loading analytics',
        onRetry: () {
          ref.invalidate(analyticsSummaryProviderProvider);
        },
      ),
    );
  }

  Widget _buildMetricCard(String label, String value, String change) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(12),
        color: AppColors.cardBackground,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            change,
            style: const TextStyle(
              color: AppColors.primary,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, bool isActive, {VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: isActive ? AppColors.primary : AppColors.textSecondary,
            size: 24,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              color: isActive ? AppColors.primary : AppColors.textSecondary,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
