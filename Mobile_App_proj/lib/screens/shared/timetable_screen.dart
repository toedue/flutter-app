import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../config/constants.dart';
import '../../config/theme.dart';
import '../../providers/schedule_provider.dart';
import '../../widgets/schedule_card.dart';
import '../../widgets/section_header.dart';

class TimetableScreen extends StatelessWidget {
  final bool canEdit;

  const TimetableScreen({super.key, this.canEdit = false});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ScheduleProvider>();
    final entries = provider.todayEntries;

    return Scaffold(
      appBar: AppBar(title: const Text('Timetable')),
      body: Column(
        children: [
          SizedBox(
            height: 48,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              itemCount: AppConstants.weekDays.length,
              itemBuilder: (context, i) {
                final day = AppConstants.weekDays[i];
                final selected = provider.selectedDay == day;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: Text(day.substring(0, 3)),
                    selected: selected,
                    onSelected: (_) => provider.setSelectedDay(day),
                    selectedColor: AppTheme.primary.withValues(alpha: 0.2),
                    checkmarkColor: AppTheme.primary,
                  ),
                );
              },
            ),
          ),
          Expanded(
            child: entries.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.event_busy, size: 64, color: Colors.grey.shade400),
                        const SizedBox(height: 16),
                        Text('No classes on ${provider.selectedDay}',
                            style: TextStyle(color: Colors.grey.shade600)),
                      ],
                    ),
                  )
                : ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      SectionHeader(
                        title: '${provider.selectedDay} Schedule',
                        actionLabel: canEdit ? 'Add' : null,
                        onAction: canEdit
                            ? () => _showAddDialog(context, provider)
                            : null,
                      ),
                      ...entries.map(
                        (e) => Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: ScheduleCard(
                            entry: e,
                            onTap: () => _showDetail(context, e.courseName, e),
                          ),
                        ),
                      ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }

  void _showDetail(BuildContext context, String title, dynamic entry) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            _detailRow(Icons.person, entry.instructor),
            _detailRow(Icons.access_time, entry.timeRange),
            _detailRow(Icons.location_on, entry.room),
            _detailRow(Icons.groups, entry.section),
          ],
        ),
      ),
    );
  }

  Widget _detailRow(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Icon(icon, size: 20, color: AppTheme.primary),
          const SizedBox(width: 12),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }

  void _showAddDialog(BuildContext context, ScheduleProvider provider) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Add Class Slot'),
        content: const Text(
          'In a production app, instructors would add sessions here. '
          'Demo data is pre-loaded for the timetable view.',
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('OK')),
        ],
      ),
    );
  }
}
