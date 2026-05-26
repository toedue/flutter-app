import '../models/announcement_model.dart';
import '../models/assignment_model.dart';
import '../models/attendance_model.dart';
import '../models/campus_location.dart';
import '../models/schedule_model.dart';
import '../models/staff_model.dart';
import '../models/user_model.dart';
import '../models/user_role.dart';

class MockData {
  static final users = <UserModel>[
    const UserModel(
      id: 'u1',
      name: 'Abel Tesfaye',
      email: 'student@astu.edu.et',
      role: UserRole.student,
      department: 'Computer Science & Engineering',
      studentId: 'UGR/1234/15',
      phone: '+251 911 234 567',
    ),
    const UserModel(
      id: 'u2',
      name: 'Dr. Selamawit Bekele',
      email: 'instructor@astu.edu.et',
      role: UserRole.instructor,
      department: 'Computer Science & Engineering',
      phone: '+251 911 876 543',
    ),
    const UserModel(
      id: 'u3',
      name: 'Ato Daniel Mekonnen',
      email: 'admin@astu.edu.et',
      role: UserRole.admin,
      department: 'ICT & Digital Services',
      phone: '+251 911 000 111',
    ),
  ];

  static final schedule = <ScheduleEntry>[
    const ScheduleEntry(
      id: 's1',
      courseCode: 'CSE 301',
      courseName: 'Software Engineering',
      instructor: 'Dr. Selamawit Bekele',
      room: 'Lab 204',
      day: 'Monday',
      startTime: '08:00',
      endTime: '10:00',
      section: 'Section A',
    ),
    const ScheduleEntry(
      id: 's2',
      courseCode: 'CSE 302',
      courseName: 'Mobile Application Development',
      instructor: 'Dr. Selamawit Bekele',
      room: 'Hall 3B',
      day: 'Monday',
      startTime: '10:30',
      endTime: '12:30',
      section: 'Section A',
    ),
    const ScheduleEntry(
      id: 's3',
      courseCode: 'CSE 303',
      courseName: 'Database Systems',
      instructor: 'Prof. Haile Girma',
      room: 'Room 105',
      day: 'Tuesday',
      startTime: '08:00',
      endTime: '10:00',
      section: 'Section A',
    ),
    const ScheduleEntry(
      id: 's4',
      courseCode: 'CSE 304',
      courseName: 'Computer Networks',
      instructor: 'Dr. Mulugeta Alemu',
      room: 'Lab 101',
      day: 'Wednesday',
      startTime: '14:00',
      endTime: '17:00',
      section: 'Section A',
    ),
    const ScheduleEntry(
      id: 's5',
      courseCode: 'CSE 305',
      courseName: 'Operating Systems',
      instructor: 'Dr. Selamawit Bekele',
      room: 'Hall 2A',
      day: 'Thursday',
      startTime: '08:00',
      endTime: '10:00',
      section: 'Section A',
    ),
    const ScheduleEntry(
      id: 's6',
      courseCode: 'CSE 306',
      courseName: 'Capstone Project',
      instructor: 'Dr. Selamawit Bekele',
      room: 'Innovation Hub',
      day: 'Friday',
      startTime: '10:00',
      endTime: '13:00',
      section: 'Section A',
    ),
  ];

  static final calendarEvents = <CalendarEvent>[
    CalendarEvent(
      id: 'e1',
      title: 'Midterm Examination Week',
      date: DateTime.now().add(const Duration(days: 14)),
      type: 'Exam',
      description: 'All CSE year-3 midterm exams scheduled.',
    ),
    CalendarEvent(
      id: 'e2',
      title: 'Registration Deadline',
      date: DateTime.now().add(const Duration(days: 7)),
      type: 'Academic',
      description: 'Add/drop courses before 5:00 PM.',
    ),
    CalendarEvent(
      id: 'e3',
      title: 'Tech Innovation Fair',
      date: DateTime.now().add(const Duration(days: 21)),
      type: 'Event',
      description: 'Student projects showcase at Main Auditorium.',
    ),
  ];

  static List<AnnouncementModel> announcements() => [
        AnnouncementModel(
          id: 'a1',
          title: 'Library Extended Hours During Exams',
          body:
              'The main library will remain open until 10:00 PM from next Monday through exam week. Study rooms on the 2nd floor require student ID.',
          department: 'Library Services',
          author: 'Registrar Office',
          publishedAt: DateTime.now().subtract(const Duration(hours: 3)),
          isPinned: true,
        ),
        AnnouncementModel(
          id: 'a2',
          title: 'CSE Lab Maintenance – Lab 204',
          body:
              'Lab 204 will be closed Wednesday 2:00–5:00 PM for network upgrades. Alternative lab: Lab 101.',
          department: 'CSE Department',
          author: 'Dr. Selamawit Bekele',
          publishedAt: DateTime.now().subtract(const Duration(hours: 8)),
        ),
        AnnouncementModel(
          id: 'a3',
          title: 'Campus Wi-Fi Maintenance',
          body:
              'ICT will perform scheduled maintenance Saturday 6:00–9:00 AM. Brief outages expected in dormitory blocks.',
          department: 'ICT Services',
          author: 'ICT Helpdesk',
          publishedAt: DateTime.now().subtract(const Duration(days: 1)),
        ),
        AnnouncementModel(
          id: 'a4',
          title: 'Student Council General Assembly',
          body:
              'All department representatives are invited to the student union hall Friday at 4:00 PM.',
          department: 'Student Affairs',
          author: 'Student Union',
          publishedAt: DateTime.now().subtract(const Duration(days: 2)),
          isRead: true,
        ),
      ];

  static final staffDirectory = <StaffMember>[
    const StaffMember(
      id: 'st1',
      name: 'Dr. Selamawit Bekele',
      title: 'Associate Professor',
      department: 'Computer Science & Engineering',
      office: 'Block B, Room 312',
      building: 'Engineering Block B',
      email: 'selamawit.b@astu.edu.et',
      phone: '+251 22 112 3401',
      officeHours: ['Mon 14:00–16:00', 'Wed 10:00–12:00'],
    ),
    const StaffMember(
      id: 'st2',
      name: 'Prof. Haile Girma',
      title: 'Professor',
      department: 'Computer Science & Engineering',
      office: 'Block B, Room 305',
      building: 'Engineering Block B',
      email: 'haile.g@astu.edu.et',
      phone: '+251 22 112 3402',
      officeHours: ['Tue 09:00–11:00', 'Thu 14:00–16:00'],
    ),
    const StaffMember(
      id: 'st3',
      name: 'Dr. Mulugeta Alemu',
      title: 'Assistant Professor',
      department: 'Computer Science & Engineering',
      office: 'Block B, Room 318',
      building: 'Engineering Block B',
      email: 'mulugeta.a@astu.edu.et',
      phone: '+251 22 112 3403',
      officeHours: ['Mon 10:00–12:00'],
    ),
    const StaffMember(
      id: 'st4',
      name: 'Ato Daniel Mekonnen',
      title: 'ICT Director',
      department: 'ICT & Digital Services',
      office: 'Admin Block, Room 102',
      building: 'Administration Building',
      email: 'daniel.m@astu.edu.et',
      phone: '+251 22 112 2001',
      officeHours: ['Mon–Fri 08:00–17:00'],
    ),
    const StaffMember(
      id: 'st5',
      name: 'W/ro Hanna Desta',
      title: 'Registrar',
      department: 'Registrar Office',
      office: 'Admin Block, Room 201',
      building: 'Administration Building',
      email: 'hanna.d@astu.edu.et',
      phone: '+251 22 112 2100',
      officeHours: ['Mon–Fri 08:30–16:30'],
    ),
  ];

  static final campusLocations = <CampusLocation>[
    const CampusLocation(
      id: 'l0',
      name: 'ASTU Main Gate',
      category: 'Campus Entry',
      building: 'ASTU Main Campus (Kebele 14, Adama)',
      floor: 'Entrance',
      description: 'Official main entrance to Adama Science & Technology University.',
      latitude: 8.5613521,
      longitude: 39.2880321,
    ),
    const CampusLocation(
      id: 'l1',
      name: 'ASTU Central Library',
      category: 'Academic',
      building: 'ASTU Library Building',
      floor: 'Ground – 3rd Floor',
      description: 'University library, study halls, and digital learning resources.',
      latitude: 8.5618,
      longitude: 39.2876,
    ),
    const CampusLocation(
      id: 'l2',
      name: 'ASTU School of Engineering & IT',
      category: 'Faculty',
      building: 'ASTU Engineering Complex',
      floor: 'Blocks A–D',
      description: 'College of Engineering and Information Technologies — CSE labs and lecture halls.',
      latitude: 8.5610,
      longitude: 39.2884,
    ),
    const CampusLocation(
      id: 'l3',
      name: 'ASTU School of Business',
      category: 'Faculty',
      building: 'ASTU Business School Building',
      floor: '1st – 3rd Floor',
      description: 'School of Business — classrooms and faculty offices.',
      latitude: 8.5612,
      longitude: 39.2879,
    ),
    const CampusLocation(
      id: 'l4',
      name: 'ASTU School of Natural Sciences',
      category: 'Faculty',
      building: 'ASTU Science Building',
      floor: '1st – 2nd Floor',
      description: 'School of Natural Sciences — laboratories and lecture rooms.',
      latitude: 8.5609,
      longitude: 39.2882,
    ),
    const CampusLocation(
      id: 'l5',
      name: 'ASTU Administration Building',
      category: 'Administration',
      building: 'ASTU Admin Block',
      floor: '1st – 3rd Floor',
      description: 'University president office, finance, and central administration.',
      latitude: 8.5615,
      longitude: 39.2888,
    ),
    const CampusLocation(
      id: 'l6',
      name: 'ASTU Registrar Office',
      category: 'Administration',
      building: 'ASTU Admin Block',
      floor: '2nd Floor',
      description: 'Enrollment, transcripts, and student records (P.O. Box 1888 Adama).',
      latitude: 8.56152,
      longitude: 39.28882,
    ),
    const CampusLocation(
      id: 'l7',
      name: 'ASTU Student Cafeteria',
      category: 'Services',
      building: 'ASTU Student Center',
      floor: 'Ground Floor',
      description: 'ASTU dining hall and student lounge.',
      latitude: 8.5606,
      longitude: 39.2872,
    ),
    const CampusLocation(
      id: 'l8',
      name: 'ASTU ICT Center',
      category: 'Services',
      building: 'ASTU Admin Block',
      floor: '1st Floor',
      description: 'Campus Wi-Fi, student portal, and IT helpdesk.',
      latitude: 8.5614,
      longitude: 39.2886,
    ),
  ];

  static final managedStudents = [
    ('Abel Tesfaye', 'UGR/1234/15', 'Active'),
    ('Meron Haile', 'UGR/1235/15', 'Active'),
    ('Yonas Bekele', 'UGR/1236/15', 'Active'),
    ('Sara Mohammed', 'UGR/1237/15', 'At Risk'),
    ('Kidus Alemayehu', 'UGR/1238/15', 'Active'),
  ];

  static final instructorCourses = [
    ('CSE 301', 'Software Engineering'),
    ('CSE 302', 'Mobile Application Development'),
    ('CSE 305', 'Operating Systems'),
    ('CSE 306', 'Capstone Project'),
  ];

  static List<AssignmentModel> get initialAssignments => [
        AssignmentModel(
          id: 'asg1',
          title: 'UML Diagrams & Requirements Doc',
          courseCode: 'CSE 301',
          courseName: 'Software Engineering',
          dueDate: DateTime.now().add(const Duration(days: 5)),
          description:
              'Submit use-case diagram, class diagram, and 2-page requirements document as PDF.',
          submittedCount: 3,
          totalStudents: managedStudents.length,
        ),
        AssignmentModel(
          id: 'asg2',
          title: 'Flutter Mini App Prototype',
          courseCode: 'CSE 302',
          courseName: 'Mobile Application Development',
          dueDate: DateTime.now().add(const Duration(days: 12)),
          description:
              'Build a 3-screen Flutter app with navigation and at least one form. Push code to GitHub.',
          submittedCount: 2,
          totalStudents: managedStudents.length,
        ),
        AssignmentModel(
          id: 'asg3',
          title: 'Process Scheduling Lab Report',
          courseCode: 'CSE 305',
          courseName: 'Operating Systems',
          dueDate: DateTime.now().subtract(const Duration(days: 1)),
          description: 'Compare FCFS, SJF, and Round Robin using the provided simulator output.',
          submittedCount: 5,
          totalStudents: managedStudents.length,
        ),
      ];

  static List<AttendanceSession> get initialAttendanceSessions {
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    return [
      AttendanceSession(
        id: 'att1',
        courseCode: 'CSE 302',
        courseName: 'Mobile Application Development',
        date: yesterday,
        records: [
          const AttendanceRecord(studentId: 'UGR/1234/15', studentName: 'Abel Tesfaye', isPresent: true),
          const AttendanceRecord(studentId: 'UGR/1235/15', studentName: 'Meron Haile', isPresent: true),
          const AttendanceRecord(studentId: 'UGR/1236/15', studentName: 'Yonas Bekele', isPresent: false),
          const AttendanceRecord(studentId: 'UGR/1237/15', studentName: 'Sara Mohammed', isPresent: true),
          const AttendanceRecord(studentId: 'UGR/1238/15', studentName: 'Kidus Alemayehu', isPresent: true),
        ],
      ),
    ];
  }

  static final systemUsers = [
    ('Abel Tesfaye', 'student@astu.edu.et', 'Student', 'Active'),
    ('Dr. Selamawit Bekele', 'instructor@astu.edu.et', 'Instructor', 'Active'),
    ('Ato Daniel Mekonnen', 'admin@astu.edu.et', 'Admin', 'Active'),
    ('Meron Haile', 'meron@astu.edu.et', 'Student', 'Active'),
    ('Prof. Haile Girma', 'haile@astu.edu.et', 'Instructor', 'Active'),
    ('Guest Account', 'guest@astu.edu.et', 'Student', 'Suspended'),
  ];
}
