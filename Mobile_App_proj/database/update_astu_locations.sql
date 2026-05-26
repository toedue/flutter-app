-- Run in phpMyAdmin: select database astu_campus → Import this file
-- Replaces all campus map places with ASTU-only locations (removes generic/off-campus names)

USE astu_campus;

DELETE FROM campus_locations;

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
