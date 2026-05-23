import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../config/theme.dart';
import '../../providers/announcement_provider.dart';
import '../../providers/auth_provider.dart';
import '../../providers/directory_provider.dart';
import '../../widgets/dashboard_header.dart';
import '../../widgets/section_header.dart';
import '../../widgets/stat_card.dart';
import '../shared/campus_map_screen.dart';
import '../shared/directory_screen.dart';
import '../shared/post_announcement_screen.dart';
import 'admin_users_screen.dart';

class AdminHomeScreen extends StatelessWidget {
  const AdminHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthProvider>().user!;
    final staffCount = context.watch<DirectoryProvider>().staff.length;
    final locationCount = context.watch<DirectoryProvider>().locations.length;
    final announcementCount = context.watch<AnnouncementProvider>().all.length;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: DashboardHeader(user: user, greeting: 'System Administration'),
          ),
          SliverPadding(
            padding: const EdgeInsets.all(16),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                Row(
                  children: [
                    Expanded(
                      child: StatCard(
                        label: 'Campus Locations',
                        value: '$locationCount',
                        icon: Icons.place,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: StatCard(
                        label: 'Staff Listed',
                        value: '$staffCount',
                        icon: Icons.badge,
                        color: AppTheme.success,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                StatCard(
                  label: 'Active Announcements',
                  value: '$announcementCount',
                  icon: Icons.campaign,
                  color: AppTheme.warning,
                ),
                const SizedBox(height: 20),
                const SectionHeader(title: 'System Management'),
                _AdminActions(
                  onUsers: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const AdminUsersScreen()),
                  ),
                  onMap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const CampusMapScreen()),
                  ),
                  onDirectory: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const DirectoryScreen()),
                  ),
                  onBroadcast: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const PostAnnouncementScreen()),
                  ),
                ),
                const SizedBox(height: 20),
                const SectionHeader(title: 'Campus Information Flow'),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _insight(Icons.trending_up, '87% of students check schedules digitally'),
                        _insight(Icons.warning_amber, 'Missed lab updates reported in 3 interviews'),
                        _insight(Icons.navigation, 'Navigation to registrar improved with map module'),
                      ],
                    ),
                  ),
                ),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _insight(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppTheme.primary, size: 20),
          const SizedBox(width: 12),
          Expanded(child: Text(text, style: const TextStyle(height: 1.4))),
        ],
      ),
    );
  }
}

class _AdminActions extends StatelessWidget {
  final VoidCallback onUsers;
  final VoidCallback onMap;
  final VoidCallback onDirectory;
  final VoidCallback onBroadcast;

  const _AdminActions({
    required this.onUsers,
    required this.onMap,
    required this.onDirectory,
    required this.onBroadcast,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _row(Icons.people, 'User Management', 'Manage student & staff accounts', onUsers),
        _row(Icons.map, 'Campus Map Data', 'Update buildings and locations', onMap),
        _row(Icons.contacts, 'Staff Directory', 'Edit contact listings', onDirectory),
        _row(Icons.broadcast_on_personal, 'Campus-wide Broadcast', 'Publish university alerts', onBroadcast),
      ],
    );
  }

  Widget _row(IconData icon, String title, String sub, VoidCallback onTap) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: AppTheme.primary.withValues(alpha: 0.12),
          child: Icon(icon, color: AppTheme.primary),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text(sub),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}
