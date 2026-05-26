import 'package:flutter/foundation.dart';

import '../models/assignment_model.dart';
import '../models/attendance_model.dart';
import '../services/campus_api.dart';
import 'assignment_provider.dart';

class InstructorProvider extends ChangeNotifier {
  List<AssignmentModel> _assignments = [];
  List<AttendanceSession> _sessions = [];
  List<(String, String, String)> _students = [];
  List<(String, String)> _courses = [];
  AttendanceSession? _activeSession;
  bool _loading = false;
  String? _error;

  List<AssignmentModel> get assignments => List.unmodifiable(_assignments);
  List<AttendanceSession> get sessions => List.unmodifiable(_sessions);
  List<(String, String, String)> get managedStudents => List.unmodifiable(_students);
  List<(String, String)> get instructorCourses => List.unmodifiable(_courses);
  AttendanceSession? get activeSession => _activeSession;
  bool get isLoading => _loading;
  String? get error => _error;

  Future<void> loadFromApi() async {
    _loading = true;
    _error = null;
    notifyListeners();

    final errors = <String>[];

    try {
      _students = await CampusApi.fetchManagedStudents();
    } catch (e) {
      errors.add('students');
      _students = [];
    }

    try {
      _assignments = await CampusApi.fetchAssignments();
    } catch (e) {
      errors.add('assignments');
      _assignments = [];
    }

    try {
      _sessions = await CampusApi.fetchAttendanceSessions();
    } catch (e) {
      errors.add('attendance');
      _sessions = [];
    }

    try {
      _courses = await CampusApi.fetchInstructorCourses();
    } catch (e) {
      errors.add('courses');
      _courses = [];
    }

    _error = errors.isEmpty ? null : 'Failed to load: ${errors.join(', ')}';
    _loading = false;
    notifyListeners();
  }

  Future<void> addAssignment({
    required String title,
    required String courseCode,
    required String courseName,
    required DateTime dueDate,
    required String description,
    AssignmentProvider? assignments,
  }) async {
    try {
      await CampusApi.createAssignment({
        'title': title,
        'course_code': courseCode,
        'course_name': courseName,
        'due_date': dueDate.toIso8601String().split('T').first,
        'description': description,
      });
      await loadFromApi();
      await assignments?.loadFromApi();
    } on CampusApiException catch (e) {
      _error = e.message;
      notifyListeners();
    }
  }

  Future<void> deleteAssignment(String id, {AssignmentProvider? assignments}) async {
    try {
      await CampusApi.deleteAssignment(id);
      await loadFromApi();
      await assignments?.loadFromApi();
    } on CampusApiException catch (e) {
      _error = e.message;
      notifyListeners();
    }
  }

  void startAttendanceSession({
    required String courseCode,
    required String courseName,
  }) {
    _activeSession = AttendanceSession(
      id: 'temp',
      courseCode: courseCode,
      courseName: courseName,
      date: DateTime.now(),
      records: _students
          .map(
            (s) => AttendanceRecord(
              studentId: s.$2,
              studentName: s.$1,
              isPresent: true,
            ),
          )
          .toList(),
    );
    notifyListeners();
  }

  void toggleStudentPresence(String studentId) {
    if (_activeSession == null) return;
    _activeSession = _activeSession!.copyWith(
      records: _activeSession!.records
          .map(
            (r) => r.studentId == studentId
                ? r.copyWith(isPresent: !r.isPresent)
                : r,
          )
          .toList(),
    );
    notifyListeners();
  }

  void markAllPresent(bool present) {
    if (_activeSession == null) return;
    _activeSession = _activeSession!.copyWith(
      records: _activeSession!.records
          .map((r) => r.copyWith(isPresent: present))
          .toList(),
    );
    notifyListeners();
  }

  Future<void> saveAttendanceSession() async {
    if (_activeSession == null) return;
    try {
      await CampusApi.saveAttendance({
        'course_code': _activeSession!.courseCode,
        'course_name': _activeSession!.courseName,
        'records': _activeSession!.records
            .map(
              (r) => {
                'student_id': r.studentId,
                'student_name': r.studentName,
                'is_present': r.isPresent,
              },
            )
            .toList(),
      });
      _activeSession = null;
      await loadFromApi();
    } on CampusApiException catch (e) {
      _error = e.message;
      notifyListeners();
    }
  }

  void cancelActiveSession() {
    _activeSession = null;
    notifyListeners();
  }
}
