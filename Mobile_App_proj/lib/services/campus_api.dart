import 'dart:convert';

import 'package:http/http.dart' as http;

import '../config/api_config.dart';
import '../models/announcement_model.dart';
import '../models/assignment_model.dart';
import '../models/system_user_model.dart';
import '../models/attendance_model.dart';
import '../models/campus_location.dart';
import '../models/schedule_model.dart';
import '../models/staff_model.dart';
import '../models/user_model.dart';
import '../models/user_role.dart';

class CampusApiException implements Exception {
  final String message;
  CampusApiException(this.message);
  @override
  String toString() => message;
}

class CampusApi {
  static Future<void> ping() async {
    final res = await http.get(Uri.parse(ApiConfig.url('/ping.php'))).timeout(
      const Duration(seconds: 8),
    );
    _decode(res);
  }

  static Future<UserModel> login(String email, String password) async {
    final res = await http
        .post(
          Uri.parse(ApiConfig.url('/login.php')),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode({'email': email.trim(), 'password': password}),
        )
        .timeout(const Duration(seconds: 12));
    final data = _decode(res);
    final u = data['user'] as Map<String, dynamic>;
    return _userFromJson(u);
  }

  static Future<List<AnnouncementModel>> fetchAnnouncements(String userId) async {
    final res = await http
        .get(Uri.parse(ApiConfig.url('/announcements.php?user_id=$userId')))
        .timeout(const Duration(seconds: 12));
    final data = _decode(res);
    return (data['data'] as List)
        .map((e) => _announcementFromJson(e as Map<String, dynamic>))
        .toList();
  }

  static Future<void> createAnnouncement(Map<String, dynamic> body) async {
    final res = await http.post(
      Uri.parse(ApiConfig.url('/announcements.php')),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(body),
    );
    _decode(res);
  }

  static Future<void> markAnnouncementRead(String userId, String announcementId) async {
    await _putAnnouncements({
      'action': 'mark_read',
      'user_id': int.parse(userId),
      'announcement_id': int.parse(announcementId),
    });
  }

  static Future<void> markAllAnnouncementsRead(String userId) async {
    await _putAnnouncements({'action': 'mark_all_read', 'user_id': int.parse(userId)});
  }

  static Future<void> toggleAnnouncementPin(String announcementId) async {
    await _putAnnouncements({
      'action': 'toggle_pin',
      'announcement_id': int.parse(announcementId),
    });
  }

  static Future<void> deleteAnnouncement(String id) async {
    final res = await http.delete(Uri.parse(ApiConfig.url('/announcements.php?id=$id')));
    _decode(res);
  }

  static Future<List<ScheduleEntry>> fetchSchedules() async {
    final res = await http.get(Uri.parse(ApiConfig.url('/schedules.php')));
    final data = _decode(res);
    return (data['data'] as List)
        .map((e) => ScheduleEntry(
              id: e['id'].toString(),
              courseCode: e['course_code'],
              courseName: e['course_name'],
              instructor: e['instructor'],
              room: e['room'],
              day: e['day'],
              startTime: e['start_time'],
              endTime: e['end_time'],
              section: e['section'],
            ))
        .toList();
  }

  static Future<List<CalendarEvent>> fetchCalendar() async {
    final res = await http.get(Uri.parse(ApiConfig.url('/calendar.php')));
    final data = _decode(res);
    return (data['data'] as List)
        .map((e) => CalendarEvent(
              id: e['id'].toString(),
              title: e['title'],
              date: DateTime.parse(e['event_date']),
              type: e['type'],
              description: e['description'],
            ))
        .toList();
  }

  static Future<List<AssignmentModel>> fetchAssignments() async {
    final res = await http.get(Uri.parse(ApiConfig.url('/assignments.php')));
    final data = _decode(res);
    return (data['data'] as List).map(_assignmentFromJson).toList();
  }

  static Future<String> createAssignment(Map<String, dynamic> body) async {
    final res = await http.post(
      Uri.parse(ApiConfig.url('/assignments.php')),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(body),
    );
    final data = _decode(res);
    return data['id'].toString();
  }

  static Future<void> deleteAssignment(String id) async {
    final res = await http.delete(Uri.parse(ApiConfig.url('/assignments.php?id=$id')));
    _decode(res);
  }

  static Future<List<AttendanceSession>> fetchAttendanceSessions() async {
    final res = await http.get(Uri.parse(ApiConfig.url('/attendance.php')));
    final data = _decode(res);
    return (data['data'] as List).map(_attendanceSessionFromJson).toList();
  }

  static Future<List<(String, String)>> fetchInstructorCourses() async {
    try {
      final res = await http.get(Uri.parse(ApiConfig.url('/courses.php')));
      final data = _decode(res);
      return (data['data'] as List)
          .map((e) => (e['course_code'] as String, e['course_name'] as String))
          .toList();
    } catch (_) {
      // Fallback if courses.php not copied yet — build from schedules
      final schedules = await fetchSchedules();
      final seen = <String>{};
      final list = <(String, String)>[];
      for (final s in schedules) {
        if (seen.add(s.courseCode)) {
          list.add((s.courseCode, s.courseName));
        }
      }
      return list;
    }
  }

  static Future<List<(String, String, String)>> fetchManagedStudents() async {
    final res = await http.get(Uri.parse(ApiConfig.url('/attendance.php?action=students')));
    final data = _decode(res);
    return (data['data'] as List)
        .map(
          (e) => (
            e['name']?.toString() ?? '',
            e['student_id']?.toString() ?? '',
            e['status']?.toString() ?? 'Active',
          ),
        )
        .where((s) => s.$1.isNotEmpty)
        .toList();
  }

  static Future<void> saveAttendance(Map<String, dynamic> body) async {
    final res = await http.post(
      Uri.parse(ApiConfig.url('/attendance.php')),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(body),
    );
    _decode(res);
  }

  static Future<List<StaffMember>> fetchStaff() async {
    final res = await http.get(Uri.parse(ApiConfig.url('/staff.php')));
    final data = _decode(res);
    return (data['data'] as List).map(_staffFromJson).toList();
  }

  static Future<List<CampusLocation>> fetchLocations() async {
    final res = await http.get(Uri.parse(ApiConfig.url('/locations.php')));
    final data = _decode(res);
    return (data['data'] as List)
        .map((e) => CampusLocation(
              id: e['id'].toString(),
              name: e['name'],
              category: e['category'],
              building: e['building'],
              floor: e['floor'],
              description: e['description'],
              latitude: (e['latitude'] as num).toDouble(),
              longitude: (e['longitude'] as num).toDouble(),
            ))
        .toList();
  }

  static Future<List<SystemUser>> fetchSystemUsers() async {
    final res = await http.get(Uri.parse(ApiConfig.url('/users.php')));
    final data = _decode(res);
    return (data['data'] as List).map(_systemUserFromJson).toList();
  }

  static Future<String> createSystemUser(Map<String, dynamic> body) async {
    final res = await http.post(
      Uri.parse(ApiConfig.url('/users.php')),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(body),
    );
    final data = _decode(res);
    return data['id'].toString();
  }

  static Future<void> deleteSystemUser(String id) async {
    final res = await http.delete(Uri.parse(ApiConfig.url('/users.php?id=$id')));
    _decode(res);
  }

  static SystemUser _systemUserFromJson(dynamic e) {
    return SystemUser(
      id: e['id'].toString(),
      name: e['name']?.toString() ?? '',
      email: e['email']?.toString() ?? '',
      role: e['role']?.toString() ?? 'student',
      roleLabel: e['role_label']?.toString() ?? 'Student',
      status: e['status']?.toString() ?? 'Active',
      department: e['department']?.toString() ?? '',
      studentId: e['student_id']?.toString(),
      phone: e['phone']?.toString(),
    );
  }

  static Future<void> _putAnnouncements(Map<String, dynamic> body) async {
    final res = await http.put(
      Uri.parse(ApiConfig.url('/announcements.php')),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(body),
    );
    _decode(res);
  }

  static Map<String, dynamic> _decode(http.Response res) {
    Map<String, dynamic> data;
    try {
      data = jsonDecode(res.body) as Map<String, dynamic>;
    } catch (_) {
      throw CampusApiException(
        'Server error (${res.statusCode}). Is XAMPP running? Import database?',
      );
    }
    if (res.statusCode >= 400 || data['success'] != true) {
      throw CampusApiException(data['message']?.toString() ?? 'Request failed');
    }
    return data;
  }

  static UserModel _userFromJson(Map<String, dynamic> u) {
    return UserModel(
      id: u['id'].toString(),
      name: u['name'],
      email: u['email'],
      role: UserRole.values.byName(u['role']),
      department: u['department'],
      studentId: u['student_id'],
      phone: u['phone'],
    );
  }

  static AnnouncementModel _announcementFromJson(Map<String, dynamic> e) {
    return AnnouncementModel(
      id: e['id'].toString(),
      title: e['title'],
      body: e['body'],
      department: e['department'],
      author: e['author'],
      publishedAt: DateTime.parse(e['published_at']),
      isPinned: e['is_pinned'] == true || e['is_pinned'] == 1,
      isRead: e['is_read'] == true || e['is_read'] == 1,
      targetAudience: UserRole.values.byName(e['target_audience'] ?? 'student'),
    );
  }

  static AssignmentModel _assignmentFromJson(dynamic e) {
    return AssignmentModel(
      id: e['id'].toString(),
      title: e['title'],
      courseCode: e['course_code'],
      courseName: e['course_name'],
      dueDate: DateTime.parse(e['due_date'].toString()),
      description: e['description'],
      submittedCount: int.parse(e['submitted_count'].toString()),
      totalStudents: int.parse(e['total_students'].toString()),
    );
  }

  static AttendanceSession _attendanceSessionFromJson(dynamic s) {
    final records = (s['records'] as List)
        .map(
          (r) => AttendanceRecord(
            studentId: r['student_id'],
            studentName: r['student_name'],
            isPresent: r['is_present'] == true || r['is_present'] == 1,
          ),
        )
        .toList();
    return AttendanceSession(
      id: s['id'].toString(),
      courseCode: s['course_code'],
      courseName: s['course_name'],
      date: DateTime.parse(s['session_date']),
      records: records,
    );
  }

  static StaffMember _staffFromJson(dynamic e) {
    final hours = e['office_hours'];
    return StaffMember(
      id: e['id'].toString(),
      name: e['name'],
      title: e['title'],
      department: e['department'],
      office: e['office'],
      building: e['building'],
      email: e['email'],
      phone: e['phone'],
      officeHours: hours is List ? List<String>.from(hours) : [],
    );
  }
}
