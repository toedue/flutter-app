enum UserRole { student, instructor, admin }

extension UserRoleX on UserRole {
  String get label {
    switch (this) {
      case UserRole.student:
        return 'Student';
      case UserRole.instructor:
        return 'Instructor';
      case UserRole.admin:
        return 'Administrator';
    }
  }

  String get dashboardTitle {
    switch (this) {
      case UserRole.student:
        return 'Student Dashboard';
      case UserRole.instructor:
        return 'Instructor Dashboard';
      case UserRole.admin:
        return 'Admin Dashboard';
    }
  }
}
