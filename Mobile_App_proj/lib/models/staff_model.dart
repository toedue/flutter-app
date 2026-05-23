class StaffMember {
  final String id;
  final String name;
  final String title;
  final String department;
  final String office;
  final String building;
  final String email;
  final String phone;
  final List<String> officeHours;

  const StaffMember({
    required this.id,
    required this.name,
    required this.title,
    required this.department,
    required this.office,
    required this.building,
    required this.email,
    required this.phone,
    this.officeHours = const [],
  });
}
