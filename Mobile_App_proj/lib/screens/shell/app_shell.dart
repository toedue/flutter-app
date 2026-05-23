import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/user_role.dart';
import '../../providers/auth_provider.dart';
import '../admin/admin_shell.dart';
import '../instructor/instructor_shell.dart';
import '../student/student_shell.dart';
import '../auth/login_screen.dart';

class AppShell extends StatelessWidget {
  const AppShell({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthProvider>().user;
    if (user == null) {
      return const LoginScreen();
    }
    switch (user.role) {
      case UserRole.student:
        return const StudentShell();
      case UserRole.instructor:
        return const InstructorShell();
      case UserRole.admin:
        return const AdminShell();
    }
  }
}
