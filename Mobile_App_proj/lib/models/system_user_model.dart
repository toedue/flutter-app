class SystemUser {
  final String id;
  final String name;
  final String email;
  final String role;
  final String roleLabel;
  final String status;
  final String department;
  final String? studentId;
  final String? phone;

  const SystemUser({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    required this.roleLabel,
    required this.status,
    required this.department,
    this.studentId,
    this.phone,
  });

  bool get isAdmin => role == 'admin';
  bool get isStudent => role == 'student';
}
