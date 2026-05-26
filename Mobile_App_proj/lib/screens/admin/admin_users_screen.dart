import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../config/constants.dart';
import '../../config/theme.dart';
import '../../models/system_user_model.dart';
import '../../providers/auth_provider.dart';
import '../../services/campus_api.dart';
import '../../widgets/modern_card.dart';

class AdminUsersScreen extends StatefulWidget {
  const AdminUsersScreen({super.key});

  @override
  State<AdminUsersScreen> createState() => _AdminUsersScreenState();
}

class _AdminUsersScreenState extends State<AdminUsersScreen> {
  List<SystemUser> _users = [];
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      _users = await CampusApi.fetchSystemUsers();
      _error = null;
    } on CampusApiException catch (e) {
      _users = [];
      _error = e.message;
    } catch (_) {
      _users = [];
      _error = 'Could not load users. Check XAMPP MySQL.';
    }
    if (mounted) setState(() => _loading = false);
  }

  Future<void> _createStudent() async {
    final nameCtrl = TextEditingController();
    final emailCtrl = TextEditingController();
    final studentIdCtrl = TextEditingController();
    final phoneCtrl = TextEditingController();
    final passwordCtrl = TextEditingController(text: AppConstants.demoPassword);
    String department = 'Computer Science & Engineering';

    final created = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setModalState) => Padding(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 20,
            bottom: MediaQuery.of(ctx).viewInsets.bottom + 20,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'Add New Student',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: nameCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Full name',
                    hintText: 'e.g. Sara Mohammed',
                  ),
                  textCapitalization: TextCapitalization.words,
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: emailCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Email',
                    hintText: 'name@astu.edu.et',
                  ),
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: studentIdCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Student ID',
                    hintText: 'UGR/1239/15',
                  ),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  value: department,
                  decoration: const InputDecoration(labelText: 'Department'),
                  items: const [
                    'Computer Science & Engineering',
                    'Electrical Engineering',
                    'Mechanical Engineering',
                    'School of Business',
                    'School of Natural Sciences',
                  ]
                      .map((d) => DropdownMenuItem(value: d, child: Text(d)))
                      .toList(),
                  onChanged: (v) {
                    if (v != null) setModalState(() => department = v);
                  },
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: phoneCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Phone (optional)',
                    hintText: '+251 9xx xxx xxx',
                  ),
                  keyboardType: TextInputType.phone,
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: passwordCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Password',
                    helperText: 'Student uses this to log in',
                  ),
                  obscureText: true,
                ),
                const SizedBox(height: 20),
                FilledButton(
                  onPressed: () async {
                    if (nameCtrl.text.trim().isEmpty ||
                        emailCtrl.text.trim().isEmpty ||
                        studentIdCtrl.text.trim().isEmpty) {
                      ScaffoldMessenger.of(ctx).showSnackBar(
                        const SnackBar(content: Text('Fill name, email, and student ID')),
                      );
                      return;
                    }
                    try {
                      await CampusApi.createSystemUser({
                        'name': nameCtrl.text.trim(),
                        'email': emailCtrl.text.trim(),
                        'student_id': studentIdCtrl.text.trim(),
                        'department': department,
                        'phone': phoneCtrl.text.trim(),
                        'password': passwordCtrl.text.trim(),
                        'role': 'student',
                        'status': 'Active',
                      });
                      if (ctx.mounted) Navigator.pop(ctx, true);
                    } on CampusApiException catch (e) {
                      if (ctx.mounted) {
                        ScaffoldMessenger.of(ctx).showSnackBar(
                          SnackBar(content: Text(e.message)),
                        );
                      }
                    }
                  },
                  child: const Text('Create Student'),
                ),
              ],
            ),
          ),
        ),
        );
      },
    );

    if (created == true && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Student account created')),
      );
      await _load();
    }
  }

  Future<void> _confirmDelete(SystemUser user) async {
    if (user.isAdmin) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Admin accounts cannot be deleted')),
      );
      return;
    }

    final currentEmail = context.read<AuthProvider>().user?.email;
    if (user.email == currentEmail) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('You cannot delete your own account')),
      );
      return;
    }

    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete user?'),
        content: Text(
          'Remove ${user.name} (${user.email})?\n\nThis cannot be undone.',
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: AppTheme.danger),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (ok != true) return;

    try {
      await CampusApi.deleteSystemUser(user.id);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${user.name} removed')),
        );
        await _load();
      }
    } on CampusApiException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message)));
      }
    }
  }

  Color _roleColor(String role) {
    switch (role) {
      case 'admin':
        return AppTheme.primary;
      case 'instructor':
        return AppTheme.warning;
      default:
        return AppTheme.success;
    }
  }

  @override
  Widget build(BuildContext context) {
    final students = _users.where((u) => u.isStudent).length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('User Management'),
        actions: [
          IconButton(icon: const Icon(Icons.refresh), onPressed: _load, tooltip: 'Refresh'),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _loading ? null : _createStudent,
        icon: const Icon(Icons.person_add),
        label: const Text('Add Student'),
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(32),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(_error!, textAlign: TextAlign.center),
                        const SizedBox(height: 16),
                        FilledButton(onPressed: _load, child: const Text('Retry')),
                      ],
                    ),
                  ),
                )
              : Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 720),
                    child: ListView(
                      padding: const EdgeInsets.fromLTRB(16, 16, 16, 88),
                      children: [
                        ModernCard(
                          child: Row(
                            children: [
                              Expanded(
                                child: _stat('Total users', '${_users.length}', Icons.groups),
                              ),
                              Container(width: 1, height: 40, color: Colors.grey.shade200),
                              Expanded(
                                child: _stat('Students', '$students', Icons.school),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),
                        ..._users.map((user) => Padding(
                              padding: const EdgeInsets.only(bottom: 10),
                              child: _UserTile(
                                user: user,
                                roleColor: _roleColor(user.role),
                                onDelete: user.isAdmin ? null : () => _confirmDelete(user),
                              ),
                            )),
                      ],
                    ),
                  ),
                ),
    );
  }

  Widget _stat(String label, String value, IconData icon) {
    return Column(
      children: [
        Icon(icon, color: AppTheme.primary, size: 22),
        const SizedBox(height: 6),
        Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        Text(label, style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
      ],
    );
  }
}

class _UserTile extends StatelessWidget {
  final SystemUser user;
  final Color roleColor;
  final VoidCallback? onDelete;

  const _UserTile({
    required this.user,
    required this.roleColor,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final suspended = user.status == 'Suspended';

    return ModernCard(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: roleColor.withValues(alpha: 0.15),
            child: Text(
              user.name.isNotEmpty ? user.name[0].toUpperCase() : '?',
              style: TextStyle(fontWeight: FontWeight.bold, color: roleColor),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(user.name, style: const TextStyle(fontWeight: FontWeight.w600)),
                Text(user.email, style: TextStyle(fontSize: 13, color: Colors.grey.shade600)),
                const SizedBox(height: 4),
                Wrap(
                  spacing: 6,
                  runSpacing: 4,
                  children: [
                    Chip(
                      label: Text(user.roleLabel, style: const TextStyle(fontSize: 11)),
                      visualDensity: VisualDensity.compact,
                      padding: EdgeInsets.zero,
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    if (user.studentId != null)
                      Text(
                        user.studentId!,
                        style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
                      ),
                  ],
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: suspended
                      ? AppTheme.danger.withValues(alpha: 0.12)
                      : AppTheme.success.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  user.status,
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: suspended ? AppTheme.danger : AppTheme.success,
                  ),
                ),
              ),
              if (onDelete != null)
                IconButton(
                  icon: const Icon(Icons.delete_outline, color: AppTheme.danger),
                  tooltip: 'Delete user',
                  onPressed: onDelete,
                ),
            ],
          ),
        ],
      ),
    );
  }
}
