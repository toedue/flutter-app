import 'package:flutter/material.dart';

import '../../config/theme.dart';

class AdminAnalyticsScreen extends StatelessWidget {
  const AdminAnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Campus Analytics')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Usage insights from deep study interviews',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 16),
          _bar('Schedule views', 0.92, AppTheme.primary),
          _bar('Announcement reads', 0.78, AppTheme.success),
          _bar('Map navigation', 0.65, AppTheme.warning),
          _bar('Directory lookups', 0.54, AppTheme.primaryDark),
          const SizedBox(height: 24),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Key findings', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 12),
                  _finding('Students miss updates when info is scattered across notice boards'),
                  _finding('Staff contact info is often outdated or hard to find'),
                  _finding('Navigation to new buildings causes delays during first weeks'),
                  _finding('Centralized alerts reduce missed lab and exam notifications'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _bar(String label, double value, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label),
              Text('${(value * 100).toInt()}%', style: TextStyle(fontWeight: FontWeight.bold, color: color)),
            ],
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: value,
              minHeight: 10,
              backgroundColor: color.withValues(alpha: 0.15),
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _finding(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.check_circle, color: AppTheme.success, size: 18),
          const SizedBox(width: 8),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }
}
