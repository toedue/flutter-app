-- ASTU Smart Campus — import in phpMyAdmin (XAMPP)
CREATE DATABASE IF NOT EXISTS astu_campus CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE astu_campus;

DROP TABLE IF EXISTS attendance_records;
DROP TABLE IF EXISTS attendance_sessions;
DROP TABLE IF EXISTS announcement_reads;
DROP TABLE IF EXISTS announcements;
DROP TABLE IF EXISTS assignments;
DROP TABLE IF EXISTS calendar_events;
DROP TABLE IF EXISTS schedules;
DROP TABLE IF EXISTS campus_locations;
DROP TABLE IF EXISTS staff;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(120) NOT NULL,
  email VARCHAR(120) NOT NULL UNIQUE,
  password VARCHAR(100) NOT NULL,
  role ENUM('student','instructor','admin') NOT NULL,
  department VARCHAR(120) NOT NULL,
  student_id VARCHAR(40) NULL,
  phone VARCHAR(40) NULL,
  status VARCHAR(20) DEFAULT 'Active'
);

CREATE TABLE announcements (
  id INT AUTO_INCREMENT PRIMARY KEY,
  title VARCHAR(200) NOT NULL,
  body TEXT NOT NULL,
  department VARCHAR(120) NOT NULL,
  author VARCHAR(120) NOT NULL,
  published_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  is_pinned TINYINT(1) NOT NULL DEFAULT 0,
  target_audience ENUM('student','instructor','admin') NOT NULL DEFAULT 'student'
);

CREATE TABLE announcement_reads (
  user_id INT NOT NULL,
  announcement_id INT NOT NULL,
  PRIMARY KEY (user_id, announcement_id),
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
  FOREIGN KEY (announcement_id) REFERENCES announcements(id) ON DELETE CASCADE
);

CREATE TABLE schedules (
  id INT AUTO_INCREMENT PRIMARY KEY,
  course_code VARCHAR(20) NOT NULL,
  course_name VARCHAR(120) NOT NULL,
  instructor VARCHAR(120) NOT NULL,
  room VARCHAR(80) NOT NULL,
  day VARCHAR(20) NOT NULL,
  start_time VARCHAR(10) NOT NULL,
  end_time VARCHAR(10) NOT NULL,
  section VARCHAR(40) NOT NULL
);

CREATE TABLE calendar_events (
  id INT AUTO_INCREMENT PRIMARY KEY,
  title VARCHAR(200) NOT NULL,
  event_date DATE NOT NULL,
  type VARCHAR(40) NOT NULL,
  description TEXT NOT NULL
);

CREATE TABLE assignments (
  id INT AUTO_INCREMENT PRIMARY KEY,
  title VARCHAR(200) NOT NULL,
  course_code VARCHAR(20) NOT NULL,
  course_name VARCHAR(120) NOT NULL,
  due_date DATE NOT NULL,
  description TEXT NOT NULL,
  submitted_count INT NOT NULL DEFAULT 0,
  total_students INT NOT NULL DEFAULT 5
);

CREATE TABLE attendance_sessions (
  id INT AUTO_INCREMENT PRIMARY KEY,
  course_code VARCHAR(20) NOT NULL,
  course_name VARCHAR(120) NOT NULL,
  session_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE attendance_records (
  id INT AUTO_INCREMENT PRIMARY KEY,
  session_id INT NOT NULL,
  student_id VARCHAR(40) NOT NULL,
  student_name VARCHAR(120) NOT NULL,
  is_present TINYINT(1) NOT NULL DEFAULT 1,
  FOREIGN KEY (session_id) REFERENCES attendance_sessions(id) ON DELETE CASCADE
);

CREATE TABLE staff (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(120) NOT NULL,
  title VARCHAR(120) NOT NULL,
  department VARCHAR(120) NOT NULL,
  office VARCHAR(120) NOT NULL,
  building VARCHAR(120) NOT NULL,
  email VARCHAR(120) NOT NULL,
  phone VARCHAR(40) NOT NULL,
  office_hours TEXT NOT NULL
);

CREATE TABLE campus_locations (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(120) NOT NULL,
  category VARCHAR(40) NOT NULL,
  building VARCHAR(120) NOT NULL,
  floor VARCHAR(80) NOT NULL,
  description TEXT NOT NULL,
  latitude DECIMAL(10,7) NOT NULL,
  longitude DECIMAL(10,7) NOT NULL
);

-- Users (password: astu123 for all demo accounts)
INSERT INTO users (name, email, password, role, department, student_id, phone, status) VALUES
('Abel Tesfaye', 'student@astu.edu.et', 'astu123', 'student', 'Computer Science & Engineering', 'UGR/1234/15', '+251 911 234 567', 'Active'),
('Dr. Selamawit Bekele', 'instructor@astu.edu.et', 'astu123', 'instructor', 'Computer Science & Engineering', NULL, '+251 911 876 543', 'Active'),
('Ato Daniel Mekonnen', 'admin@astu.edu.et', 'astu123', 'admin', 'ICT & Digital Services', NULL, '+251 911 000 111', 'Active'),
('Meron Haile', 'meron@astu.edu.et', 'astu123', 'student', 'Computer Science & Engineering', 'UGR/1235/15', NULL, 'Active'),
('Prof. Haile Girma', 'haile@astu.edu.et', 'astu123', 'instructor', 'Computer Science & Engineering', NULL, NULL, 'Active'),
('Guest Account', 'guest@astu.edu.et', 'astu123', 'student', 'Computer Science & Engineering', 'UGR/9999/15', NULL, 'Suspended');

INSERT INTO announcements (title, body, department, author, published_at, is_pinned, target_audience) VALUES
('Library Extended Hours During Exams', 'The main library will remain open until 10:00 PM during exam week.', 'Library Services', 'Registrar Office', NOW() - INTERVAL 3 HOUR, 1, 'student'),
('CSE Lab Maintenance – Lab 204', 'Lab 204 closed Wednesday 2:00–5:00 PM. Use Lab 101 instead.', 'CSE Department', 'Dr. Selamawit Bekele', NOW() - INTERVAL 8 HOUR, 0, 'student'),
('Campus Wi-Fi Maintenance', 'Brief outages expected Saturday 6:00–9:00 AM in dorm blocks.', 'ICT Services', 'ICT Helpdesk', NOW() - INTERVAL 1 DAY, 0, 'student'),
('Student Council General Assembly', 'Department representatives invited Friday 4:00 PM.', 'Student Affairs', 'Student Union', NOW() - INTERVAL 2 DAY, 0, 'student');

INSERT INTO announcement_reads (user_id, announcement_id) VALUES (1, 4);

INSERT INTO schedules (course_code, course_name, instructor, room, day, start_time, end_time, section) VALUES
('CSE 301', 'Software Engineering', 'Dr. Selamawit Bekele', 'Lab 204', 'Monday', '08:00', '10:00', 'Section A'),
('CSE 302', 'Mobile Application Development', 'Dr. Selamawit Bekele', 'Hall 3B', 'Monday', '10:30', '12:30', 'Section A'),
('CSE 303', 'Database Systems', 'Prof. Haile Girma', 'Room 105', 'Tuesday', '08:00', '10:00', 'Section A'),
('CSE 304', 'Computer Networks', 'Dr. Mulugeta Alemu', 'Lab 101', 'Wednesday', '14:00', '17:00', 'Section A'),
('CSE 305', 'Operating Systems', 'Dr. Selamawit Bekele', 'Hall 2A', 'Thursday', '08:00', '10:00', 'Section A'),
('CSE 306', 'Capstone Project', 'Dr. Selamawit Bekele', 'Innovation Hub', 'Friday', '10:00', '13:00', 'Section A');

INSERT INTO calendar_events (title, event_date, type, description) VALUES
('Midterm Examination Week', DATE_ADD(CURDATE(), INTERVAL 14 DAY), 'Exam', 'All CSE year-3 midterm exams scheduled.'),
('Registration Deadline', DATE_ADD(CURDATE(), INTERVAL 7 DAY), 'Academic', 'Add/drop courses before 5:00 PM.'),
('Tech Innovation Fair', DATE_ADD(CURDATE(), INTERVAL 21 DAY), 'Event', 'Student projects showcase at Main Auditorium.');

INSERT INTO assignments (title, course_code, course_name, due_date, description, submitted_count, total_students) VALUES
('UML Diagrams & Requirements Doc', 'CSE 301', 'Software Engineering', DATE_ADD(CURDATE(), INTERVAL 5 DAY), 'Submit use-case and class diagrams as PDF.', 3, 5),
('Flutter Mini App Prototype', 'CSE 302', 'Mobile Application Development', DATE_ADD(CURDATE(), INTERVAL 12 DAY), 'Build a 3-screen Flutter app with navigation.', 2, 5),
('Process Scheduling Lab Report', 'CSE 305', 'Operating Systems', DATE_SUB(CURDATE(), INTERVAL 1 DAY), 'Compare FCFS, SJF, and Round Robin.', 5, 5);

INSERT INTO attendance_sessions (course_code, course_name, session_date) VALUES
('CSE 302', 'Mobile Application Development', NOW() - INTERVAL 1 DAY);

INSERT INTO attendance_records (session_id, student_id, student_name, is_present) VALUES
(1, 'UGR/1234/15', 'Abel Tesfaye', 1),
(1, 'UGR/1235/15', 'Meron Haile', 1),
(1, 'UGR/1236/15', 'Yonas Bekele', 0),
(1, 'UGR/1237/15', 'Sara Mohammed', 1),
(1, 'UGR/1238/15', 'Kidus Alemayehu', 1);

INSERT INTO staff (name, title, department, office, building, email, phone, office_hours) VALUES
('Dr. Selamawit Bekele', 'Associate Professor', 'Computer Science & Engineering', 'Block B, Room 312', 'Engineering Block B', 'selamawit.b@astu.edu.et', '+251 22 112 3401', 'Mon 14:00–16:00|Wed 10:00–12:00'),
('Prof. Haile Girma', 'Professor', 'Computer Science & Engineering', 'Block B, Room 305', 'Engineering Block B', 'haile.g@astu.edu.et', '+251 22 112 3402', 'Tue 09:00–11:00|Thu 14:00–16:00'),
('Dr. Mulugeta Alemu', 'Assistant Professor', 'Computer Science & Engineering', 'Block B, Room 318', 'Engineering Block B', 'mulugeta.a@astu.edu.et', '+251 22 112 3403', 'Mon 10:00–12:00'),
('Ato Daniel Mekonnen', 'ICT Director', 'ICT & Digital Services', 'Admin Block, Room 102', 'Administration Building', 'daniel.m@astu.edu.et', '+251 22 112 2001', 'Mon–Fri 08:00–17:00'),
('W/ro Hanna Desta', 'Registrar', 'Registrar Office', 'Admin Block, Room 201', 'Administration Building', 'hanna.d@astu.edu.et', '+251 22 112 2100', 'Mon–Fri 08:30–16:30');

INSERT INTO campus_locations (name, category, building, floor, description, latitude, longitude) VALUES
('ASTU Main Gate', 'Campus Entry', 'ASTU Main Campus (Kebele 14, Adama)', 'Entrance', 'Official main entrance to Adama Science & Technology University.', 8.5613521, 39.2880321),
('ASTU Central Library', 'Academic', 'ASTU Library Building', 'Ground - 3rd Floor', 'University library, study halls, and digital learning resources.', 8.5618000, 39.2876000),
('ASTU School of Engineering & IT', 'Faculty', 'ASTU Engineering Complex', 'Blocks A-D', 'College of Engineering and Information Technologies - CSE labs and lecture halls.', 8.5610000, 39.2884000),
('ASTU School of Business', 'Faculty', 'ASTU Business School Building', '1st - 3rd Floor', 'School of Business - classrooms and faculty offices.', 8.5612000, 39.2879000),
('ASTU School of Natural Sciences', 'Faculty', 'ASTU Science Building', '1st - 2nd Floor', 'School of Natural Sciences - laboratories and lecture rooms.', 8.5609000, 39.2882000),
('ASTU Administration Building', 'Administration', 'ASTU Admin Block', '1st - 3rd Floor', 'University president office, finance, and central administration.', 8.5615000, 39.2888000),
('ASTU Registrar Office', 'Administration', 'ASTU Admin Block', '2nd Floor', 'Enrollment, transcripts, and student records (P.O. Box 1888 Adama).', 8.5615200, 39.2888200),
('ASTU Student Cafeteria', 'Services', 'ASTU Student Center', 'Ground Floor', 'ASTU dining hall and student lounge.', 8.5606000, 39.2872000),
('ASTU ICT Center', 'Services', 'ASTU Admin Block', '1st Floor', 'Campus Wi-Fi, student portal, and IT helpdesk.', 8.5614000, 39.2886000);
