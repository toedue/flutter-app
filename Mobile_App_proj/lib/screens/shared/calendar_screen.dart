import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../config/theme.dart';
import '../../providers/schedule_provider.dart';
import '../../utils/date_utils.dart';

class CalendarScreen extends StatelessWidget {
  const CalendarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final events = context.watch<ScheduleProvider>().calendarEvents;

    return Scaffold(
      appBar: AppBar(title: const Text('Academic Calendar')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: events.length,
        itemBuilder: (context, i) {
          final e = events[i];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: AppTheme.accent.withValues(alpha: 0.2),
                child: Text(
                  formatDate(e.date).split(' ')[1],
                  style: const TextStyle(fontWeight: FontWeight.bold, color: AppTheme.primaryDark),
                ),
              ),
              title: Text(e.title, style: const TextStyle(fontWeight: FontWeight.w600)),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 4),
                  Chip(
                    label: Text(e.type, style: const TextStyle(fontSize: 11)),
                    visualDensity: VisualDensity.compact,
                    padding: EdgeInsets.zero,
                  ),
                  const SizedBox(height: 4),
                  Text(e.description),
                  Text(formatDate(e.date), style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
                ],
              ),
              isThreeLine: true,
            ),
          );
        },
      ),
    );
  }
}
