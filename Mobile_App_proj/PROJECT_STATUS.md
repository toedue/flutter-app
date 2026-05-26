# ASTU Smart Campus — Project status

## Daily run (you only)

1. **XAMPP** → Start **Apache** + **MySQL**
2. Double-click **`START_DAILY.bat`** (or `START_APP.bat`)

Login: `astu123` on any demo account.

---

## All features — MySQL connected

| Feature | Student | Instructor | Admin | Database |
|---------|---------|------------|-------|----------|
| Login / roles | Yes | Yes | Yes | `users` |
| Dashboard | Yes | Yes | Yes | live stats |
| Timetable | Yes | Yes | — | `schedules` |
| Academic calendar | Yes | — | — | `calendar_events` |
| Announcements read | Yes | — | — | `announcements` |
| Post announcement | — | Yes | Yes | `announcements` |
| Pin / delete announcement | — | — | Yes | `announcements` |
| Campus map (Google) | Yes | — | Yes | `campus_locations` |
| Staff directory | Yes | Yes | Yes | `staff` |
| Assignments CRUD | — | Yes | — | `assignments` |
| Attendance save | — | Yes | — | `attendance_*` |
| Student list | — | Yes | — | `users` |
| User management | — | — | Yes | `users` |
| Analytics screen | — | — | Yes | UI + study notes |

---

## Tech stack (for instructor)

- **Flutter** app (Chrome / mobile)
- **PHP API** in `C:\xampp\htdocs\astu_campus_api`
- **MySQL** database `astu_campus`

---

## One-time files

| File | When |
|------|------|
| `database/astu_campus_import.sql` | Import once in phpMyAdmin |
| `COPY_API_TO_XAMPP.bat` | Run once (or after API changes) |
| `CHECK_SETUP.bat` | Test if something breaks |

---

## Project complete for

- CSE Final Project demo (Smart Campus Companion)
- 3 role dashboards
- Real MySQL data (not fake mock in app)
