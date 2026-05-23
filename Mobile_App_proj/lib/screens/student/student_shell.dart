import 'package:flutter/material.dart';

import '../../widgets/role_shell_scaffold.dart';
import '../shared/announcements_screen.dart';
import '../shared/campus_map_screen.dart';
import '../shared/profile_screen.dart';
import '../shared/timetable_screen.dart';
import 'student_home_screen.dart';

class StudentShell extends StatefulWidget {
  const StudentShell({super.key});

  @override
  State<StudentShell> createState() => _StudentShellState();
}

class _StudentShellState extends State<StudentShell> {
  int _index = 0;

  static const _pages = [
    StudentHomeScreen(),
    TimetableScreen(),
    AnnouncementsScreen(),
    CampusMapScreen(),
    ProfileScreen(),
  ];

  static const _destinations = [
    NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home_rounded), label: 'Home'),
    NavigationDestination(icon: Icon(Icons.calendar_today_outlined), selectedIcon: Icon(Icons.calendar_today_rounded), label: 'Schedule'),
    NavigationDestination(icon: Icon(Icons.campaign_outlined), selectedIcon: Icon(Icons.campaign_rounded), label: 'Alerts'),
    NavigationDestination(icon: Icon(Icons.map_outlined), selectedIcon: Icon(Icons.map_rounded), label: 'Campus'),
    NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person_rounded), label: 'Profile'),
  ];

  @override
  Widget build(BuildContext context) {
    return RoleShellScaffold(
      index: _index,
      onIndexChanged: (i) => setState(() => _index = i),
      pages: _pages,
      destinations: _destinations,
    );
  }
}
