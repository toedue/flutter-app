import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/directory_provider.dart';
import '../../widgets/staff_card.dart';

class DirectoryScreen extends StatelessWidget {
  const DirectoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<DirectoryProvider>();
    final staff = provider.staff;

    return Scaffold(
      appBar: AppBar(title: const Text('Staff Directory')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Search by name, title, or department...',
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: provider.setStaffQuery,
            ),
          ),
          Expanded(
            child: staff.isEmpty
                ? const Center(child: Text('No staff found'))
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: staff.length,
                    itemBuilder: (context, i) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: StaffCard(staff: staff[i]),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
