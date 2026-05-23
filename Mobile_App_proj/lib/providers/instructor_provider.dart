import 'package:flutter/foundation.dart';

import '../models/assignment_model.dart';
import '../models/attendance_model.dart';
import '../services/mock_data.dart';

class InstructorProvider extends ChangeNotifier {
  List<AssignmentModel> _assignments = List.from(MockData.initialAssignments);
  List<AttendanceSession> _sessions = List.from(MockData.initialAttendanceSessions);
  AttendanceSession? _activeSession;

  List<AssignmentModel> get assignments => List.unmodifiable(_assignments);
  List<AttendanceSession> get sessions => List.unmodifiable(_sessions);
  AttendanceSession? get activeSession => _activeSession;

  void addAssignment({
    required String title,
    required String courseCode,
    required String courseName,
    required DateTime dueDate,
    required String description,
  }) {
    _assignments = [
      AssignmentModel(
        id: 'asg${DateTime.now().millisecondsSinceEpoch}',
        title: title,
        courseCode: courseCode,
        courseName: courseName,
        dueDate: dueDate,
        description: description,
        submittedCount: 0,
        totalStudents: MockData.managedStudents.length,
      ),
      ..._assignments,
    ];
    notifyListeners();
  }

  void deleteAssignment(String id) {
    _assignments = _assignments.where((a) => a.id != id).toList();
    notifyListeners();
  }

  void startAttendanceSession({
    required String courseCode,
    required String courseName,
  }) {
    _activeSession = AttendanceSession(
      id: 'att${DateTime.now().millisecondsSinceEpoch}',
      courseCode: courseCode,
      courseName: courseName,
      date: DateTime.now(),
      records: MockData.managedStudents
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

  void saveAttendanceSession() {
    if (_activeSession == null) return;
    _sessions = [_activeSession!, ..._sessions];
    _activeSession = null;
    notifyListeners();
  }

  void cancelActiveSession() {
    _activeSession = null;
    notifyListeners();
  }
}
