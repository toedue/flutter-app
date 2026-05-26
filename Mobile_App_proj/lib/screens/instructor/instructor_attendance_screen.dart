import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../config/theme.dart';
import '../../models/attendance_model.dart';
import '../../providers/instructor_provider.dart';
class InstructorAttendanceScreen extends StatelessWidget {
  const InstructorAttendanceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<InstructorProvider>();
    final active = provider.activeSession;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Attendance'),
        actions: [
          if (active != null)
            TextButton(
              onPressed: () {
                provider.saveAttendanceSession();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Attendance saved')),
                );
              },
              child: const Text('Save', style: TextStyle(color: Colors.white)),
            ),
        ],
      ),
      body: active != null
          ? _ActiveAttendanceView(session: active)
          : _AttendanceHome(sessions: provider.sessions),
    );
  }
}

class _AttendanceHome extends StatelessWidget {
  final List<AttendanceSession> sessions;

  const _AttendanceHome({required this.sessions});

  @override
  Widget build(BuildContext context) {
    final courses = context.watch<InstructorProvider>().instructorCourses;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          color: AppTheme.primary.withValues(alpha: 0.08),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Take attendance',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text(
                  'Select a class to mark who is present today.',
                  style: TextStyle(color: Colors.grey.shade700),
                ),
                const SizedBox(height: 16),
                if (courses.isEmpty)
                  const Text('No courses loaded from MySQL.')
                else
                  ...courses.map(
                    (c) => Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: FilledButton.tonal(
                        onPressed: () {
                          context.read<InstructorProvider>().startAttendanceSession(
                                courseCode: c.$1,
                                courseName: c.$2,
                              );
                        },
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Text('${c.$1} — ${c.$2}'),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 24),
        const Text('Recent sessions', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        if (sessions.isEmpty)
          Text('No saved sessions yet', style: TextStyle(color: Colors.grey.shade600))
        else
          ...sessions.map((s) => _SessionSummaryCard(session: s)),
      ],
    );
  }
}

class _ActiveAttendanceView extends StatelessWidget {
  final AttendanceSession session;

  const _ActiveAttendanceView({required this.session});

  @override
  Widget build(BuildContext context) {
    final provider = context.read<InstructorProvider>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          margin: const EdgeInsets.all(16),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppTheme.success.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${session.courseCode} — ${session.courseName}',
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              Text(
                DateFormat('EEEE, MMM d • HH:mm').format(session.date),
                style: TextStyle(fontSize: 13, color: Colors.grey.shade700),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  _countChip('Present', session.presentCount, AppTheme.success),
                  const SizedBox(width: 8),
                  _countChip('Absent', session.absentCount, AppTheme.danger),
                  const Spacer(),
                  Text(
                    '${(session.attendanceRate * 100).round()}%',
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                ],
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              TextButton.icon(
                onPressed: () => provider.markAllPresent(true),
                icon: const Icon(Icons.done_all, size: 18),
                label: const Text('All present'),
              ),
              TextButton.icon(
                onPressed: () => provider.markAllPresent(false),
                icon: const Icon(Icons.clear_all, size: 18),
                label: const Text('All absent'),
              ),
              const Spacer(),
              TextButton(
                onPressed: provider.cancelActiveSession,
                child: const Text('Cancel', style: TextStyle(color: AppTheme.danger)),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: session.records.length,
            itemBuilder: (context, i) {
              final r = session.records[i];
              return Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: CheckboxListTile(
                  value: r.isPresent,
                  onChanged: (_) => provider.toggleStudentPresence(r.studentId),
                  title: Text(r.studentName, style: const TextStyle(fontWeight: FontWeight.w600)),
                  subtitle: Text(r.studentId),
                  secondary: CircleAvatar(
                    backgroundColor: r.isPresent
                        ? AppTheme.success.withValues(alpha: 0.15)
                        : AppTheme.danger.withValues(alpha: 0.15),
                    child: Icon(
                      r.isPresent ? Icons.check : Icons.close,
                      color: r.isPresent ? AppTheme.success : AppTheme.danger,
                      size: 20,
                    ),
                  ),
                  activeColor: AppTheme.success,
                ),
              );
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: FilledButton(
            onPressed: () {
              provider.saveAttendanceSession();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    'Saved: ${session.presentCount} present, ${session.absentCount} absent',
                  ),
                ),
              );
            },
            child: const Text('Save attendance'),
          ),
        ),
      ],
    );
  }

  Widget _countChip(String label, int count, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        '$label: $count',
        style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: color),
      ),
    );
  }
}

class _SessionSummaryCard extends StatelessWidget {
  final AttendanceSession session;

  const _SessionSummaryCard({required this.session});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: AppTheme.primary.withValues(alpha: 0.12),
          child: Text(
            '${(session.attendanceRate * 100).round()}%',
            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: AppTheme.primary),
          ),
        ),
        title: Text('${session.courseCode} — ${session.courseName}',
            style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text(
          '${DateFormat('MMM d, yyyy').format(session.date)} • '
          '${session.presentCount} present, ${session.absentCount} absent',
        ),
        trailing: const Icon(Icons.chevron_right),
        onTap: () {
          showModalBottomSheet(
            context: context,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            builder: (ctx) => Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(session.courseName, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  ...session.records.map(
                    (r) => ListTile(
                      dense: true,
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(
                        r.isPresent ? Icons.check_circle : Icons.cancel,
                        color: r.isPresent ? AppTheme.success : AppTheme.danger,
                        size: 20,
                      ),
                      title: Text(r.studentName),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
