import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/user_role.dart';
import '../../providers/auth_provider.dart';
import '../../services/app_data_loader.dart';
import '../admin/admin_shell.dart';
import '../auth/login_screen.dart';
import '../instructor/instructor_shell.dart';
import '../student/student_shell.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final err = await AppDataLoader.loadAll(context);
      if (!mounted || err == null) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('MySQL: $err'),
          duration: const Duration(seconds: 5),
          action: SnackBarAction(
            label: 'Retry',
            onPressed: () => AppDataLoader.loadAll(context),
          ),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthProvider>().user;
    if (user == null) return const LoginScreen();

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
