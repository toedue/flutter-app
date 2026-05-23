import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../config/theme.dart';
import '../../providers/announcement_provider.dart';
import '../../providers/auth_provider.dart';
import '../../providers/schedule_provider.dart';
import '../../widgets/announcement_card.dart';
import '../../widgets/dashboard_header.dart';
import '../../widgets/schedule_card.dart';
import '../../widgets/section_header.dart';
import '../../widgets/stat_card.dart';
import '../shared/calendar_screen.dart';
import '../shared/directory_screen.dart';

class StudentHomeScreen extends StatelessWidget {
  const StudentHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthProvider>().user!;
    final schedule = context.watch<ScheduleProvider>().todaySchedule;
    final announcements = context.watch<AnnouncementProvider>().all.take(2).toList();

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: DashboardHeader(user: user)),
          SliverPadding(
            padding: const EdgeInsets.all(16),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                Row(
                  children: [
                    Expanded(
                      child: StatCard(
                        label: 'Classes Today',
                        value: '${schedule.length}',
                        icon: Icons.class_,
                        color: AppTheme.primary,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: StatCard(
                        label: 'Unread Alerts',
                        value: '${context.watch<AnnouncementProvider>().unreadCount}',
                        icon: Icons.notifications_active,
                        color: AppTheme.warning,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                const SectionHeader(title: 'Quick Access'),
                const SizedBox(height: 8),
                _QuickActions(
                  onCalendar: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const CalendarScreen()),
                  ),
                  onDirectory: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const DirectoryScreen()),
                  ),
                ),
                const SizedBox(height: 20),
                SectionHeader(
                  title: "Today's Schedule",
                  actionLabel: schedule.isEmpty ? null : 'See all',
                  onAction: null,
                ),
                if (schedule.isEmpty)
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Center(
                        child: Text('No classes scheduled for today',
                            style: TextStyle(color: Colors.grey.shade600)),
                      ),
                    ),
                  )
                else
                  ...schedule.take(2).map(
                        (e) => Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: ScheduleCard(entry: e),
                        ),
                      ),
                const SizedBox(height: 12),
                const SectionHeader(title: 'Latest Announcements'),
                ...announcements.map(
                  (a) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: AnnouncementCard(
                      announcement: a,
                      onTap: () => context.read<AnnouncementProvider>().markAsRead(a.id),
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
}

class _QuickActions extends StatelessWidget {
  final VoidCallback onCalendar;
  final VoidCallback onDirectory;

  const _QuickActions({required this.onCalendar, required this.onDirectory});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: _action(Icons.calendar_month, 'Academic Calendar', onCalendar)),
        const SizedBox(width: 12),
        Expanded(child: _action(Icons.contacts, 'Staff Directory', onDirectory)),
      ],
    );
  }

  Widget _action(IconData icon, String label, VoidCallback onTap) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Icon(icon, color: AppTheme.primary, size: 28),
              const SizedBox(height: 8),
              Text(label, textAlign: TextAlign.center, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
            ],
          ),
        ),
      ),
    );
  }
}
