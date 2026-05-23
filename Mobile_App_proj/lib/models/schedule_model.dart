class ScheduleEntry {
  final String id;
  final String courseCode;
  final String courseName;
  final String instructor;
  final String room;
  final String day;
  final String startTime;
  final String endTime;
  final String section;

  const ScheduleEntry({
    required this.id,
    required this.courseCode,
    required this.courseName,
    required this.instructor,
    required this.room,
    required this.day,
    required this.startTime,
    required this.endTime,
    required this.section,
  });

  String get timeRange => '$startTime – $endTime';
}

class CalendarEvent {
  final String id;
  final String title;
  final DateTime date;
  final String type;
  final String description;

  const CalendarEvent({
    required this.id,
    required this.title,
    required this.date,
    required this.type,
    required this.description,
  });
}
