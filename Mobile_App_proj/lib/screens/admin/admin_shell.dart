import 'package:flutter/material.dart';

import '../../widgets/role_shell_scaffold.dart';
import '../shared/announcements_screen.dart';
import '../shared/campus_map_screen.dart';
import '../shared/profile_screen.dart';
import 'admin_analytics_screen.dart';
import 'admin_home_screen.dart';
import 'admin_users_screen.dart';

class AdminShell extends StatefulWidget {
  const AdminShell({super.key});

  @override
  State<AdminShell> createState() => _AdminShellState();
}

class _AdminShellState extends State<AdminShell> {
  int _index = 0;

  static const _pages = [
    AdminHomeScreen(),
    AdminUsersScreen(),
    AnnouncementsScreen(isAdminView: true),
    AdminAnalyticsScreen(),
    ProfileScreen(),
  ];

  static const _destinations = [
    NavigationDestination(icon: Icon(Icons.admin_panel_settings_outlined), selectedIcon: Icon(Icons.admin_panel_settings), label: 'Admin'),
    NavigationDestination(icon: Icon(Icons.people_outline), selectedIcon: Icon(Icons.people_rounded), label: 'Users'),
    NavigationDestination(icon: Icon(Icons.campaign_outlined), selectedIcon: Icon(Icons.campaign_rounded), label: 'Content'),
    NavigationDestination(icon: Icon(Icons.insights_outlined), selectedIcon: Icon(Icons.insights_rounded), label: 'Analytics'),
    NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person_rounded), label: 'Profile'),
  ];

  @override
  Widget build(BuildContext context) {
    return RoleShellScaffold(
      index: _index,
      onIndexChanged: (i) => setState(() => _index = i),
      pages: _pages,
      destinations: _destinations,
      floatingActionButton: _index == 0
          ? FloatingActionButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CampusMapScreen()),
              ),
              child: const Icon(Icons.map_rounded),
            )
          : null,
    );
  }
}
