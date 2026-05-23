class AssignmentModel {
  final String id;
  final String title;
  final String courseCode;
  final String courseName;
  final DateTime dueDate;
  final String description;
  final int submittedCount;
  final int totalStudents;

  const AssignmentModel({
    required this.id,
    required this.title,
    required this.courseCode,
    required this.courseName,
    required this.dueDate,
    required this.description,
    required this.submittedCount,
    required this.totalStudents,
  });

  double get submissionRate =>
      totalStudents == 0 ? 0 : submittedCount / totalStudents;

  bool get isOverdue => DateTime.now().isAfter(dueDate);

  AssignmentModel copyWith({
    int? submittedCount,
  }) {
    return AssignmentModel(
      id: id,
      title: title,
      courseCode: courseCode,
      courseName: courseName,
      dueDate: dueDate,
      description: description,
      submittedCount: submittedCount ?? this.submittedCount,
      totalStudents: totalStudents,
    );
  }
}
