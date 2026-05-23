import 'package:flutter/material.dart';

import '../../config/theme.dart';
import '../../services/mock_data.dart';

class InstructorStudentsScreen extends StatelessWidget {
  const InstructorStudentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Students')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: MockData.managedStudents.length,
        itemBuilder: (context, i) {
          final (name, id, status) = MockData.managedStudents[i];
          final atRisk = status == 'At Risk';
          return Card(
            margin: const EdgeInsets.only(bottom: 10),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: atRisk
                    ? AppTheme.danger.withValues(alpha: 0.15)
                    : AppTheme.primary.withValues(alpha: 0.15),
                child: Text(
                  name[0],
                  style: TextStyle(
                    color: atRisk ? AppTheme.danger : AppTheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              title: Text(name, style: const TextStyle(fontWeight: FontWeight.w600)),
              subtitle: Text(id),
              trailing: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: atRisk
                      ? AppTheme.danger.withValues(alpha: 0.12)
                      : AppTheme.success.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  status,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: atRisk ? AppTheme.danger : AppTheme.success,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
