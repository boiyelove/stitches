import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../providers/maintenance_provider.dart';
import '../../widgets/base_safe_area.dart';
import '../../widgets/offline_indicator.dart';

class MaintenanceDashboard1 extends ConsumerWidget {
  const MaintenanceDashboard1({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final overdueTasksAsync = ref.watch(overdueTasksProvider);
    final recentRepairsAsync = ref.watch(repairEntriesProvider);

    return BaseSafeArea(
      child: Scaffold(
        backgroundColor: const Color(0xFF111418),
        appBar: AppBar(
          title: Text('Dashboard', style: GoogleFonts.inter(color: Colors.white)),
          backgroundColor: const Color(0xFF111418),
          actions: [
            IconButton(
              onPressed: () => Navigator.pushNamed(context, '/user-settings'),
              icon: const Icon(Icons.settings, color: Colors.white),
            ),
          ],
        ),
        drawer: Drawer(
          backgroundColor: const Color(0xFF1C2127),
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              DrawerHeader(
                decoration: const BoxDecoration(color: Color(0xFF111418)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.build_circle, size: 48, color: Colors.white),
                    const SizedBox(height: 8),
                    Text('Repairs', style: GoogleFonts.inter(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                    Text('Maintenance Management', style: GoogleFonts.inter(color: Colors.white70, fontSize: 14)),
                  ],
                ),
              ),
              _buildDrawerSection(context, 'Assets', [
                _DrawerItem('Asset List', Icons.inventory_2, '/asset-list'),
                _DrawerItem('Add Asset', Icons.add_box, '/add-edit-asset'),
                _DrawerItem('Machine Details', Icons.precision_manufacturing, '/machine1'),
              ]),
              _buildDrawerSection(context, 'Maintenance', [
                _DrawerItem('Dashboard', Icons.dashboard, '/dashboard1'),
                _DrawerItem('Calendar', Icons.calendar_month, '/maintenance-calendar'),
                _DrawerItem('Schedule Task', Icons.schedule, '/schedule'),
                _DrawerItem('History Log', Icons.history, '/history'),
                _DrawerItem('Alerts', Icons.warning, '/alerts'),
              ]),
              _buildDrawerSection(context, 'Repairs', [
                _DrawerItem('New Repair', Icons.handyman, '/repair1'),
                _DrawerItem('Repair History', Icons.list_alt, '/history'),
              ]),
              _buildDrawerSection(context, 'Inventory', [
                _DrawerItem('Parts Dashboard', Icons.inventory, '/inventory'),
                _DrawerItem('Add Part', Icons.add_circle, '/add-part'),
                _DrawerItem('Usage Tracker', Icons.trending_up, '/parts-usage'),
                _DrawerItem('Suppliers', Icons.local_shipping, '/suppliers'),
              ]),
              _buildDrawerSection(context, 'Reports', [
                _DrawerItem('Maintenance Report', Icons.assessment, '/report'),
                _DrawerItem('Inventory Report', Icons.bar_chart, '/inventory-reports'),
                _DrawerItem('Custom Reports', Icons.analytics, '/custom-report-builder'),
                _DrawerItem('Predictive Insights', Icons.insights, '/predictive'),
              ]),
              _buildDrawerSection(context, 'User Management', [
                _DrawerItem('Users', Icons.people, '/user-management'),
                _DrawerItem('Add User', Icons.person_add, '/add-user'),
                _DrawerItem('Teams', Icons.groups, '/team-management'),
                _DrawerItem('Roles', Icons.admin_panel_settings, '/roles'),
                _DrawerItem('Activity Log', Icons.history_toggle_off, '/user-activity'),
              ]),
              _buildDrawerSection(context, 'Settings & Help', [
                _DrawerItem('Settings', Icons.settings, '/settings-hub'),
                _DrawerItem('Help & Support', Icons.help, '/help-support'),
                _DrawerItem('About', Icons.info, '/about'),
              ]),
            ],
          ),
        ),
        body: Column(
          children: [
            const OfflineIndicator(),
            Expanded(
              child: RefreshIndicator(
                onRefresh: () async {
                  ref.invalidate(overdueTasksProvider);
                  ref.invalidate(repairEntriesProvider);
                },
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildQuickActions(context),
                      const SizedBox(height: 16),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 20, 16, 12),
                        child: Text(
                          'Critical Alerts',
                          style: GoogleFonts.inter(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      overdueTasksAsync.when(
                        data: (tasks) {
                          if (tasks.isEmpty) {
                            return Container(
                              margin: const EdgeInsets.symmetric(horizontal: 16),
                              padding: const EdgeInsets.all(24),
                              decoration: BoxDecoration(
                                color: const Color(0xFF1C2127),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Center(
                                child: Text(
                                  'No overdue tasks',
                                  style: GoogleFonts.inter(
                                    color: Colors.white70,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                            );
                          }

                          return Column(
                            children: tasks.take(3).map((task) {
                              return Container(
                                margin: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF1C2127),
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
                                    color: Colors.red.withValues(alpha: 0.3),
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    const Icon(
                                      Icons.warning,
                                      color: Colors.red,
                                      size: 24,
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            task.type,
                                            style: GoogleFonts.inter(
                                              color: Colors.white,
                                              fontSize: 16,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            'Overdue • ${task.priority ?? "Normal"}',
                                            style: GoogleFonts.inter(
                                              color: Colors.white70,
                                              fontSize: 14,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }).toList(),
                          );
                        },
                        loading: () => const Center(
                          child: Padding(
                            padding: EdgeInsets.all(24.0),
                            child: CircularProgressIndicator(),
                          ),
                        ),
                        error: (error, stack) => Container(
                          margin: const EdgeInsets.symmetric(horizontal: 16),
                          padding: const EdgeInsets.all(16),
                          child: Text(
                            'Error loading alerts',
                            style: GoogleFonts.inter(color: Colors.red),
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                        child: Text(
                          'Recent Repairs',
                          style: GoogleFonts.inter(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      recentRepairsAsync.when(
                        data: (repairs) {
                          if (repairs.isEmpty) {
                            return Container(
                              margin: const EdgeInsets.symmetric(horizontal: 16),
                              padding: const EdgeInsets.all(24),
                              decoration: BoxDecoration(
                                color: const Color(0xFF1C2127),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Center(
                                child: Text(
                                  'No repairs recorded',
                                  style: GoogleFonts.inter(
                                    color: Colors.white70,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                            );
                          }

                          return Column(
                            children: repairs.take(5).map((repair) {
                              return Container(
                                margin: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF1C2127),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      repair.description,
                                      style: GoogleFonts.inter(
                                        color: Colors.white,
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                      ),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    const SizedBox(height: 8),
                                    Row(
                                      children: [
                                        Text(
                                          _formatDate(repair.date),
                                          style: GoogleFonts.inter(
                                            color: Colors.white70,
                                            fontSize: 14,
                                          ),
                                        ),
                                        if (repair.cost != null) ...[
                                          const SizedBox(width: 16),
                                          Text(
                                            '\$${repair.cost!.toStringAsFixed(2)}',
                                            style: GoogleFonts.inter(
                                              color: Colors.white70,
                                              fontSize: 14,
                                            ),
                                          ),
                                        ],
                                      ],
                                    ),
                                  ],
                                ),
                              );
                            }).toList(),
                          );
                        },
                        loading: () => const Center(
                          child: Padding(
                            padding: EdgeInsets.all(24.0),
                            child: CircularProgressIndicator(),
                          ),
                        ),
                        error: (error, stack) => Container(
                          margin: const EdgeInsets.symmetric(horizontal: 16),
                          padding: const EdgeInsets.all(16),
                          child: Text(
                            'Error loading repairs',
                            style: GoogleFonts.inter(color: Colors.red),
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            Navigator.pushNamed(context, '/repair1');
          },
          backgroundColor: const Color(0xFF007AFF),
          child: const Icon(Icons.add, color: Colors.white),
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  Widget _buildQuickActions(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Quick Actions', style: GoogleFonts.inter(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          GridView.count(
            crossAxisCount: 3,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            children: [
              _buildQuickActionCard(context, 'Assets', Icons.inventory_2, '/asset-list'),
              _buildQuickActionCard(context, 'Repairs', Icons.handyman, '/repair1'),
              _buildQuickActionCard(context, 'Parts', Icons.inventory, '/inventory'),
              _buildQuickActionCard(context, 'Schedule', Icons.schedule, '/schedule'),
              _buildQuickActionCard(context, 'Reports', Icons.assessment, '/report'),
              _buildQuickActionCard(context, 'Users', Icons.people, '/user-management'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActionCard(BuildContext context, String title, IconData icon, String route) {
    return InkWell(
      onTap: () => Navigator.pushNamed(context, route),
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF1C2127),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: const Color(0xFF007AFF), size: 32),
            const SizedBox(height: 8),
            Text(title, style: GoogleFonts.inter(color: Colors.white, fontSize: 12)),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawerSection(BuildContext context, String title, List<_DrawerItem> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Text(title, style: GoogleFonts.inter(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.bold)),
        ),
        ...items.map((item) => ListTile(
          leading: Icon(item.icon, color: Colors.white70, size: 20),
          title: Text(item.title, style: GoogleFonts.inter(color: Colors.white, fontSize: 14)),
          onTap: () {
            Navigator.pop(context);
            Navigator.pushNamed(context, item.route);
          },
        )),
        const Divider(color: Color(0xFF2C3137), height: 1),
      ],
    );
  }
}

class _DrawerItem {
  final String title;
  final IconData icon;
  final String route;

  _DrawerItem(this.title, this.icon, this.route);
}
