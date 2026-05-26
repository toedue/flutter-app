import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../config/theme.dart';
import '../../models/assignment_model.dart';
import '../../providers/announcement_provider.dart';
import '../../providers/assignment_provider.dart';
import '../../providers/auth_provider.dart';
import '../../providers/schedule_provider.dart';
import '../../widgets/modern_card.dart';
import 'student_assignments_screen.dart';
import '../../widgets/announcement_card.dart';
import '../../widgets/announcement_detail_sheet.dart';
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
    final assignments = context.watch<AssignmentProvider>();
    final upcoming = assignments.upcoming.take(2).toList();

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
                        label: 'Assignments',
                        value: '${assignments.assignments.length}',
                        icon: Icons.assignment,
                        color: AppTheme.warning,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                const SectionHeader(title: 'Quick Access'),
                const SizedBox(height: 8),
                _QuickActions(
                  onAssignments: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const StudentAssignmentsScreen()),
                  ),
                  onCalendar: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const CalendarScreen()),
                  ),
                  onDirectory: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const DirectoryScreen()),
                  ),
                ),
                if (upcoming.isNotEmpty) ...[
                  const SizedBox(height: 20),
                  SectionHeader(
                    title: 'Upcoming Assignments',
                    actionLabel: 'See all',
                    onAction: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const StudentAssignmentsScreen()),
                    ),
                  ),
                  ...upcoming.map(
                    (a) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: _AssignmentPreview(
                        assignment: a,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const StudentAssignmentsScreen()),
                        ),
                      ),
                    ),
                  ),
                ],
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
                      onTap: () {
                        context.read<AnnouncementProvider>().markAsRead(a.id);
                        AnnouncementDetailSheet.show(context, a);
                      },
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
  final VoidCallback onAssignments;
  final VoidCallback onCalendar;
  final VoidCallback onDirectory;

  const _QuickActions({
    required this.onAssignments,
    required this.onCalendar,
    required this.onDirectory,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: _action(Icons.assignment, 'Assignments', onAssignments)),
        const SizedBox(width: 8),
        Expanded(child: _action(Icons.calendar_month, 'Calendar', onCalendar)),
        const SizedBox(width: 8),
        Expanded(child: _action(Icons.contacts, 'Directory', onDirectory)),
      ],
    );
  }

  Widget _action(IconData icon, String label, VoidCallback onTap) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 14),
          child: Column(
            children: [
              Icon(icon, color: AppTheme.primary, size: 26),
              const SizedBox(height: 6),
              Text(
                label,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AssignmentPreview extends StatelessWidget {
  final AssignmentModel assignment;
  final VoidCallback onTap;

  const _AssignmentPreview({required this.assignment, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ModernCard(
      onTap: onTap,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        children: [
          Icon(
            assignment.isOverdue ? Icons.warning_amber : Icons.assignment_outlined,
            color: assignment.isOverdue ? AppTheme.danger : AppTheme.primary,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  assignment.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                Text(
                  assignment.courseCode,
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                ),
              ],
            ),
          ),
          const Icon(Icons.chevron_right, color: Colors.grey),
        ],
      ),
    );
  }
}
