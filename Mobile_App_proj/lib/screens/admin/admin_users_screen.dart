import 'package:flutter/material.dart';

import '../../config/theme.dart';
import '../../services/mock_data.dart';

class AdminUsersScreen extends StatelessWidget {
  const AdminUsersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('User Management'),
        actions: [
          IconButton(
            icon: const Icon(Icons.person_add),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('User creation would connect to backend API')),
              );
            },
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: MockData.systemUsers.length,
        itemBuilder: (context, i) {
          final (name, email, role, status) = MockData.systemUsers[i];
          final suspended = status == 'Suspended';
          return Card(
            margin: const EdgeInsets.only(bottom: 10),
            child: ListTile(
              leading: CircleAvatar(
                child: Text(name[0], style: const TextStyle(fontWeight: FontWeight.bold)),
              ),
              title: Text(name, style: const TextStyle(fontWeight: FontWeight.w600)),
              subtitle: Text('$email\n$role'),
              isThreeLine: true,
              trailing: PopupMenuButton<String>(
                itemBuilder: (_) => [
                  const PopupMenuItem(value: 'edit', child: Text('Edit')),
                  PopupMenuItem(
                    value: suspended ? 'activate' : 'suspend',
                    child: Text(suspended ? 'Activate' : 'Suspend'),
                  ),
                ],
                onSelected: (_) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Action on $name (demo)')),
                  );
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: suspended
                        ? AppTheme.danger.withValues(alpha: 0.12)
                        : AppTheme.success.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    status,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: suspended ? AppTheme.danger : AppTheme.success,
                    ),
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
