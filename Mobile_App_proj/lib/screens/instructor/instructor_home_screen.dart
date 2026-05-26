import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../config/theme.dart';
import '../../providers/auth_provider.dart';
import '../../providers/schedule_provider.dart';
import '../../providers/instructor_provider.dart';
import '../../widgets/dashboard_header.dart';
import '../../widgets/schedule_card.dart';
import '../../widgets/section_header.dart';
import '../../widgets/modern_card.dart';
import '../../widgets/stat_card.dart';
import '../shared/directory_screen.dart';
import '../shared/post_announcement_screen.dart';
import 'instructor_assignments_screen.dart';
import 'instructor_attendance_screen.dart';

class InstructorHomeScreen extends StatefulWidget {
  const InstructorHomeScreen({super.key});

  @override
  State<InstructorHomeScreen> createState() => _InstructorHomeScreenState();
}

class _InstructorHomeScreenState extends State<InstructorHomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final p = context.read<InstructorProvider>();
      if (p.managedStudents.isEmpty && !p.isLoading) {
        p.loadFromApi();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthProvider>().user!;
    final instructor = context.watch<InstructorProvider>();
    final today = context.watch<ScheduleProvider>().todaySchedule;
    final myClasses = today
        .where((e) => e.instructor.contains(user.name.split(' ').last))
        .toList();

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: DashboardHeader(user: user, greeting: 'Instructor Portal'),
          ),
          SliverPadding(
            padding: const EdgeInsets.all(16),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                Row(
                  children: [
                    Expanded(
                      child: StatCard(
                        label: 'My Classes Today',
                        value: '${myClasses.length}',
                        icon: Icons.school,
                        color: AppTheme.success,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: StatCard(
                        label: 'Students',
                        value: '${instructor.managedStudents.length}',
                        icon: Icons.groups,
                        color: AppTheme.primary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                const SectionHeader(title: 'Instructor Actions'),
                _ActionGrid(
                  onPost: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const PostAnnouncementScreen()),
                  ),
                  onDirectory: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const DirectoryScreen()),
                  ),
                  onAssignments: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const InstructorAssignmentsScreen()),
                  ),
                  onAttendance: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const InstructorAttendanceScreen()),
                  ),
                ),
                const SizedBox(height: 20),
                const SectionHeader(title: 'Upcoming Sessions'),
                if (myClasses.isEmpty)
                  const Card(
                    child: Padding(
                      padding: EdgeInsets.all(20),
                      child: Text('No sessions assigned to you today'),
                    ),
                  )
                else
                  ...myClasses.map(
                    (e) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: ScheduleCard(entry: e),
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

class _ActionGrid extends StatelessWidget {
  final VoidCallback onPost;
  final VoidCallback onDirectory;
  final VoidCallback onAssignments;
  final VoidCallback onAttendance;

  const _ActionGrid({
    required this.onPost,
    required this.onDirectory,
    required this.onAssignments,
    required this.onAttendance,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: 1.4,
      children: [
        _tile(Icons.campaign, 'Post Alert', onPost, AppTheme.warning),
        _tile(Icons.contacts, 'Directory', onDirectory, AppTheme.primary),
        _tile(Icons.assignment, 'Assignments', onAssignments, AppTheme.success),
        _tile(Icons.analytics_outlined, 'Attendance', onAttendance, AppTheme.primaryDark),
      ],
    );
  }

  Widget _tile(IconData icon, String label, VoidCallback onTap, Color color) {
    return ModernCard(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 28),
          ),
          const SizedBox(height: 10),
          Text(label, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
        ],
      ),
    );
  }
}
