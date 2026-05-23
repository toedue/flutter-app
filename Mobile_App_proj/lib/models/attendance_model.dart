class AttendanceRecord {
  final String studentId;
  final String studentName;
  final bool isPresent;

  const AttendanceRecord({
    required this.studentId,
    required this.studentName,
    required this.isPresent,
  });

  AttendanceRecord copyWith({bool? isPresent}) {
    return AttendanceRecord(
      studentId: studentId,
      studentName: studentName,
      isPresent: isPresent ?? this.isPresent,
    );
  }
}

class AttendanceSession {
  final String id;
  final String courseCode;
  final String courseName;
  final DateTime date;
  final List<AttendanceRecord> records;

  const AttendanceSession({
    required this.id,
    required this.courseCode,
    required this.courseName,
    required this.date,
    required this.records,
  });

  int get presentCount => records.where((r) => r.isPresent).length;
  int get absentCount => records.length - presentCount;
  double get attendanceRate =>
      records.isEmpty ? 0 : presentCount / records.length;

  AttendanceSession copyWith({List<AttendanceRecord>? records}) {
    return AttendanceSession(
      id: id,
      courseCode: courseCode,
      courseName: courseName,
      date: date,
      records: records ?? this.records,
    );
  }
}
