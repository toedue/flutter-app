# ASTU Smart Campus Companion

**A cross-platform mobile & web application for Adama Science and Technology University (ASTU)**  
*Computer Science and Engineering — Final Year Project · Smart Campus (Problem 1)*

[![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.x-0175C2?logo=dart&logoColor=white)](https://dart.dev)
[![PHP](https://img.shields.io/badge/Backend-PHP%20%2B%20MySQL-777BB4?logo=php&logoColor=white)](https://www.php.net/)
[![XAMPP](https://img.shields.io/badge/Server-XAMPP-FB7A24)](https://www.apachefriends.org/)

> **Status:** Complete — Flutter UI, PHP REST API, and MySQL database integrated.  
> **Quick start:** XAMPP (Apache + MySQL) → `COPY_API_TO_XAMPP.bat` → `START_APP.bat` → login with `astu123`.

<p align="center">
  <img src="screenshots/01_login.png" alt="ASTU Smart Campus Companion" width="720" />
</p>

---

## Table of Contents

1. [Overview](#overview)
2. [Problem Statement & Solution](#problem-statement--solution)
3. [Key Features](#key-features)
4. [Screenshots](#screenshots)
5. [System Architecture](#system-architecture)
6. [Technology Stack](#technology-stack)
7. [Project Structure](#project-structure)
8. [Database Design](#database-design)
9. [REST API (PHP + MySQL)](#rest-api-php--mysql)
10. [Installation & Setup](#installation--setup)
11. [Running the Application](#running-the-application)
12. [Demo Accounts](#demo-accounts)
13. [User Guide by Role](#user-guide-by-role)
14. [Configuration](#configuration)
15. [Presentation & Defense Tips](#presentation--defense-tips)
16. [Sharing with Teammates](#sharing-with-teammates)
17. [Troubleshooting](#troubleshooting)
18. [Limitations & Future Work](#limitations--future-work)
19. [References](#references)
20. [License](#license)

---

## Overview

The **ASTU Smart Campus Companion** is a full-stack smart campus solution that helps students, instructors, and administrators interact with university services from a single modern application. Instead of scattered paper notices, disconnected spreadsheets, and manual attendance sheets, the app centralizes:

- **Academic schedules** and calendar events  
- **Campus announcements** with read tracking and pinning  
- **Assignments** (instructors create; students view)  
- **Attendance** sessions for instructors  
- **Campus navigation** with ASTU-only building locations  
- **Staff directory**  
- **User management** for system administrators  

The **Flutter** front end talks to a **PHP REST API** hosted on **XAMPP**, which persists all data in a **MySQL** database named `astu_campus`. This demonstrates a realistic three-tier architecture suitable for a CSE capstone project: **presentation → business logic (API) → database**.

---

## Problem Statement & Solution

| Campus challenge | How this app addresses it |
|------------------|---------------------------|
| Students miss notices posted on boards | Push-style **announcements** with unread badges and pinned alerts |
| Timetables are hard to access on the go | **Weekly schedule** and **today’s classes** on the student dashboard |
| Instructors use paper for attendance | **Digital attendance** with present/absent toggles saved to MySQL |
| Assignment details are shared informally | **Assignments module** — instructors post; students see due dates and instructions |
| New students struggle to find buildings | **Campus map** with ASTU locations + Google Maps integration |
| Admins lack a simple user overview | **User management** — create students, delete accounts, view roles/status |

---

## Key Features

### Student

| Feature | Description |
|---------|-------------|
| **Dashboard** | Classes today, assignment count, quick links to calendar & directory |
| **Timetable** | Weekly class schedule from `schedules` table |
| **Assignments** | View all instructor-posted assignments; due dates, course, full instructions |
| **Announcements** | Read campus alerts; mark as read; responsive detail dialog |
| **Campus map** | ASTU buildings only (Main Gate, Library, Engineering, etc.) |
| **Staff directory** | Search faculty and staff by name or department |
| **Academic calendar** | University events from `calendar_events` |
| **Profile** | Logged-in student info |

### Instructor

| Feature | Description |
|---------|-------------|
| **Dashboard** | Today’s classes, managed student count, quick actions |
| **Assignments** | Create, list, and delete assignments (stored in MySQL) |
| **Attendance** | Start session by course, mark students present/absent, save to database |
| **Students** | View managed student list from database |
| **Post announcement** | Publish notices to students (optional pin) |
| **Staff directory** | Same as student |
| **Announcements** | View campus-wide updates |

### Administrator

| Feature | Description |
|---------|-------------|
| **Dashboard** | System stats: users, announcements, campus locations |
| **User management** | **Create new student** accounts; **delete** non-admin users; refresh list |
| **Announcements** | Post, pin, and delete announcements |
| **Campus map** | Manage/view location data |
| **Analytics** | Visual summary screen for presentation |
| **Quick actions** | Links to user management, announcements, map |

### Cross-cutting

- **Role-based login** (student / instructor / admin)  
- **Material Design 3** UI with ASTU-themed colors  
- **Real-time data** from MySQL (not hard-coded mock data in production flow)  
- **Works in Chrome** (web) for easy demos; supports Android with emulator URL config  
- **Offline-friendly error messages** when XAMPP is not running  

---

## Screenshots

The following captures were taken from the live application connected to **XAMPP MySQL** on a local machine. All screens reflect real data stored in the `astu_campus` database.

### Authentication

**Login screen** — email/password sign-in with quick-role chips (Student, Instructor, Admin).

![ASTU Campus login screen](screenshots/01_login.png)

---

### Student portal

**Student dashboard** — today’s schedule, assignment count, quick access, and latest announcements.

![Student home dashboard](screenshots/02_student_home.png)

**My assignments** — assignments posted by instructors, loaded from the `assignments` table.

![Student assignments list](screenshots/03_student_assignments.png)

**Announcements** — pinned notices and full update list with read tracking.

![Announcements screen](screenshots/04_announcements.png)

**Announcement detail** — responsive reader dialog (readable on wide desktop and mobile).

![Announcement detail dialog](screenshots/05_announcement_detail.png)

**Campus map** — Google Maps embed plus ASTU-only building list (Main Gate, Library, Engineering, etc.).

![Campus map with ASTU locations](screenshots/06_campus_map.png)

<p align="center">
  <img src="screenshots/06_campus_map2.png" alt="Campus location list" width="48%" />
  <img src="screenshots/06_campus_map4.png" alt="Location detail" width="48%" />
</p>

---

### Instructor portal

**Instructor dashboard** — classes today, managed student count, and quick actions.

![Instructor home dashboard](screenshots/07_instructor_home.png)

**Assignments management** — create, view, and delete course assignments.

![Instructor assignments screen](screenshots/08_instructor_assignments.png)

**Attendance** — start a session, mark students present/absent, save to MySQL.

![Attendance session](screenshots/09_attendance.png)

<p align="center">
  <img src="screenshots/09_attendance2.png" alt="Attendance course selection" width="48%" />
  <img src="screenshots/09_attendance3.png" alt="Attendance save confirmation" width="48%" />
</p>

---

### Administrator portal

**Admin dashboard** — system overview and shortcuts to management tools.

![Admin dashboard](screenshots/admin_page.png)

**User management** — list all users, add new students, delete non-admin accounts.

![Admin user management](screenshots/10_admin_users.png)

---

### Backend & database (MySQL + phpMyAdmin)

**phpMyAdmin** — `astu_campus` database tables (`users`, `announcements`, `schedules`, `assignments`, etc.) proving persistent storage behind the app.

![phpMyAdmin astu_campus database](screenshots/11_phpmyadmin.png)

---

## System Architecture

```mermaid
flowchart TB
    subgraph Client["Flutter App (Chrome / Android / Windows)"]
        UI[Screens & Widgets]
        PROV[Provider State Management]
        API_CLIENT[CampusApi / HTTP Client]
        UI --> PROV --> API_CLIENT
    end

    subgraph Server["XAMPP on localhost"]
        APACHE[Apache Web Server]
        PHP[PHP REST API\nastu_campus_api/]
        MYSQL[(MySQL Database\nastu_campus)]
        APACHE --> PHP --> MYSQL
    end

    API_CLIENT -->|HTTP JSON| PHP
```

**Data flow example (login):**

1. User enters email/password in Flutter.  
2. App sends `POST /login.php` with JSON body.  
3. PHP queries `users` table in MySQL.  
4. On success, returns user profile (id, name, role, department).  
5. App routes to Student, Instructor, or Admin shell.

---

## Technology Stack

| Layer | Technology | Purpose |
|-------|------------|---------|
| **Frontend** | Flutter 3.x (Dart) | Cross-platform UI |
| **State management** | Provider | Auth, schedules, announcements, assignments, etc. |
| **HTTP** | `http` package | REST calls to PHP API |
| **Maps** | Google Maps embed + `url_launcher` | Campus map (web iframe / mobile WebView) |
| **Backend** | PHP 8.x on Apache | REST endpoints in `xampp_api/` |
| **Database** | MySQL 8 / MariaDB | Persistent storage via XAMPP |
| **Tools** | XAMPP, phpMyAdmin, VS Code / Cursor | Local dev & DB admin |

**Main dependencies** (`pubspec.yaml`): `provider`, `http`, `intl`, `url_launcher`, `webview_flutter`, `webview_flutter_web`

---

## Project Structure

```text
Mobile_App_proj/
├── lib/                          # Flutter application source
│   ├── config/                   # Theme, API URL, constants
│   ├── models/                   # Data models (user, schedule, assignment, …)
│   ├── providers/                # ChangeNotifier state (auth, announcements, …)
│   ├── services/                 # campus_api.dart, auth_service.dart, app_data_loader.dart
│   ├── screens/
│   │   ├── auth/                 # Login
│   │   ├── student/              # Student shell & home, assignments
│   │   ├── instructor/         # Instructor shell, assignments, attendance
│   │   ├── admin/                # Admin shell, users, analytics
│   │   └── shared/               # Announcements, map, timetable, profile, …
│   └── widgets/                # Reusable UI (cards, map, announcement detail)
├── xampp_api/                    # PHP backend (copy to htdocs)
│   ├── bootstrap.php             # DB connection, JSON helpers
│   ├── config.php                # MySQL credentials
│   ├── login.php, users.php, announcements.php, …
├── database/
│   ├── astu_campus_import.sql    # Recommended full import
│   ├── astu_campus.sql           # Legacy import (use import file instead)
│   └── update_astu_locations.sql # Refresh campus locations only
├── screenshots/                  # App screenshots (embedded in this README)
├── START_APP.bat                 # Run app in Chrome
├── START_DAILY.bat               # Daily shortcut (XAMPP + app)
├── COPY_API_TO_XAMPP.bat         # Deploy API to C:\xampp\htdocs
├── CHECK_SETUP.bat               # Verify Flutter + API
├── SETUP_XAMPP.md                # Detailed XAMPP guide
└── README.md                     # This file
```

---

## Database Design

Database name: **`astu_campus`**

| Table | Purpose |
|-------|---------|
| `users` | Students, instructors, admins (email, password, role, department, student_id, status) |
| `announcements` | Campus notices (title, body, department, author, pinned, target audience) |
| `announcement_reads` | Which user has read which announcement |
| `schedules` | Weekly timetable entries |
| `calendar_events` | Academic calendar |
| `assignments` | Instructor assignments (title, course, due date, submission counts) |
| `attendance_sessions` | Attendance session headers |
| `attendance_records` | Per-student present/absent per session |
| `staff` | Staff directory |
| `campus_locations` | ASTU map pins (name, category, lat/lng) |

Import file: **`database/astu_campus_import.sql`** (create database `astu_campus` in phpMyAdmin first, then import).

---

## REST API (PHP + MySQL)

Base URL (local): **`http://127.0.0.1/astu_campus_api`**

| Endpoint | Methods | Description |
|----------|---------|-------------|
| `ping.php` | GET | Health check + database connection |
| `login.php` | POST | Authenticate user |
| `users.php` | GET, POST, DELETE | List users; create student; delete user |
| `announcements.php` | GET, POST, PUT, DELETE | Announcements CRUD + read/pin |
| `schedules.php` | GET | Timetable |
| `calendar.php` | GET | Calendar events |
| `assignments.php` | GET, POST, DELETE | Assignments |
| `attendance.php` | GET, POST | Sessions, students, save attendance |
| `courses.php` | GET | Instructor courses |
| `staff.php` | GET | Staff directory |
| `locations.php` | GET | Campus locations (ASTU-only filter) |

**Test API in browser:**  
http://127.0.0.1/astu_campus_api/ping.php  

Expected response:

```json
{"success":true,"message":"ASTU Campus API is running","database":"astu_campus"}
```

---

## Installation & Setup

### Prerequisites

| Software | Version | Notes |
|----------|---------|-------|
| **Flutter SDK** | 3.2+ stable | [flutter.dev](https://flutter.dev) — enable web: `flutter config --enable-web` |
| **XAMPP** | Latest | Apache + MySQL — [apachefriends.org](https://www.apachefriends.org/) |
| **Chrome** | Latest | Default target for `START_APP.bat` |
| **Git** (optional) | Any | Clone this repository |

### Step 1 — Install Flutter

1. Download Flutter SDK for Windows.  
2. Add `flutter\bin` to your system **PATH**.  
3. Run: `flutter doctor`  
4. Enable web: `flutter config --enable-web`  

### Step 2 — Install & start XAMPP

1. Install XAMPP to `C:\xampp`.  
2. Open **XAMPP Control Panel**.  
3. Start **Apache** and **MySQL** (both must show green “Running”).

### Step 3 — Create MySQL database

1. Open http://localhost/phpmyadmin  
2. Click **New** → database name: `astu_campus` → **Create**  
3. Select `astu_campus` in the left sidebar  
4. **Import** → choose `database/astu_campus_import.sql` → **Go**  
5. Confirm tables exist: `users`, `announcements`, `schedules`, `assignments`, etc.

> If you see `#1046 No database selected` on the old `astu_campus.sql`, ignore it and use **`astu_campus_import.sql`** only.

### Step 4 — Deploy PHP API

Double-click:

```text
COPY_API_TO_XAMPP.bat
```

This copies `xampp_api/` → `C:\xampp\htdocs\astu_campus_api\`

Verify: http://127.0.0.1/astu_campus_api/ping.php

### Step 5 — Install Flutter packages

```bash
cd Mobile_App_proj
flutter pub get
```

### Step 6 — (Optional) Verify setup

Double-click **`CHECK_SETUP.bat`** — checks Flutter and API reachability.

---

## Running the Application

### Daily workflow (recommended)

1. Start **Apache** + **MySQL** in XAMPP.  
2. Double-click **`START_DAILY.bat`** or **`START_APP.bat`**.  
3. Wait 1–3 minutes for the first build (do not close the terminal).  
4. Chrome opens automatically → log in with a demo account.

### VS Code / Cursor

1. Open this project folder.  
2. Install **Dart** and **Flutter** extensions.  
3. Press **F5** or run launch config **Run ASTU Campus (Chrome)**.

### Keyboard shortcuts (while app is running)

| Key | Action |
|-----|--------|
| `r` | Hot reload (after small UI changes) |
| `R` | Hot restart (after logic/provider changes) |
| `q` | Quit |

**Presentation tip:** Press **F11** in Chrome for fullscreen demo.

---

## Demo Accounts

Password for all demo accounts: **`astu123`**

| Role | Email | What to demonstrate |
|------|--------|---------------------|
| **Student** | `student@astu.edu.et` | Schedule, assignments, announcements, map |
| **Instructor** | `instructor@astu.edu.et` | Create assignment, attendance, post notice |
| **Admin** | `admin@astu.edu.et` | User management, pin/delete announcements |

You can also tap **Student / Instructor / Admin** chips on the login screen for quick fill.

**Additional MySQL users** (same password): `meron@astu.edu.et`, `haile@astu.edu.et`, `guest@astu.edu.et` (suspended — shows blocked login).

---

## User Guide by Role

### Student workflow

1. Log in as student.  
2. **Home** — see today’s classes and assignment count.  
3. **Schedule** — full weekly timetable.  
4. **Alerts** — tap announcement → read full notice in dialog.  
5. **Assignments** (from home quick action) — view work posted by instructors.  
6. **Campus** — browse ASTU buildings; open in Google Maps.  
7. **Profile** — view account details; log out.

### Instructor workflow

1. Log in as instructor.  
2. **Assignments** → **New** → fill title, course, due date → saves to MySQL.  
3. **Attendance** → pick course → mark students → **Save** (writes to `attendance_sessions`).  
4. **Post** announcement from home or alerts tab.  
5. Confirm **Students** count on dashboard matches database.

### Admin workflow

1. Log in as admin.  
2. **Users** → **Add Student** → enter name, email, student ID → create account.  
3. Delete test users with trash icon (admins cannot be deleted).  
4. **Alerts** → post or pin announcements; delete if needed.  
5. Show **Campus** locations and **Analytics** for judges.

---

## Configuration

### API base URL (`lib/config/api_config.dart`)

| Platform | URL |
|----------|-----|
| Chrome / Windows | `http://127.0.0.1/astu_campus_api` |
| Android emulator | `http://10.0.2.2/astu_campus_api` |

### MySQL password (`xampp_api/config.php`)

```php
define('DB_HOST', '127.0.0.1');
define('DB_USER', 'root');
define('DB_PASS', '');  // set your password if not empty
define('DB_NAME', 'astu_campus');
```

After editing, run **`COPY_API_TO_XAMPP.bat`** again.

### Flutter SDK path

If Flutter is not in PATH, edit paths in:

- `.vscode/settings.json`  
- `START_APP.bat` / `RUN_APP.bat`  

Default used in batch files: `C:\flutter\flutter_windows_3.44.0-stable\flutter`

---

## Presentation & Defense Tips

1. **Show the stack:** Flutter UI → `ping.php` → phpMyAdmin tables.  
2. **Live demo order:** Login → Student schedule → Instructor creates assignment → Student sees it → Admin creates user.  
3. **Prove MySQL:** Change data in phpMyAdmin, refresh app (pull to refresh or re-login).  
4. **Mention security note:** Demo uses plain-text passwords; production would use hashing (bcrypt) and HTTPS.  
5. **Campus map:** Explain list is ASTU-only; Google embed may show nearby roads from Google’s data.  

Suggested talking points for instructors:

- Three-tier architecture  
- Role-based access control  
- RESTful API design  
- Responsive UI (mobile + desktop web)  

---

## Sharing with Teammates

Each teammate needs on **their own PC**:

1. Flutter SDK + Chrome  
2. XAMPP (Apache + MySQL running)  
3. Import `database/astu_campus_import.sql`  
4. Run `COPY_API_TO_XAMPP.bat`  
5. Run `START_APP.bat`  

Share via **GitHub** or **ZIP** of the whole project folder.  
See **`SETUP_FOR_FRIENDS.md`** for a shortened friend guide.

---

## Troubleshooting

| Problem | Solution |
|---------|----------|
| **“Cannot reach XAMPP” / MySQL error** | Start Apache + MySQL in XAMPP; run `COPY_API_TO_XAMPP.bat`; test `ping.php` in browser |
| **Flutter not found** | Install Flutter; add to PATH or fix path in `START_APP.bat` |
| **Chrome does not open** | Run `flutter devices` — enable web; run `flutter run -d chrome` manually |
| **Empty assignments / students = 0** | Re-import SQL; ensure API files are in `htdocs`; hot restart (`R`) |
| **404 on API** | Run `COPY_API_TO_XAMPP.bat`; check folder `C:\xampp\htdocs\astu_campus_api` |
| **Login fails** | Use exact emails from demo table; password `astu123`; check `users` table in phpMyAdmin |
| **Map blank** | Needs internet; tap **Open full Google Maps** |
| **phpMyAdmin import errors** | Use `astu_campus_import.sql` only; create database first, then select it before import |
| **User create fails “email exists”** | Use a unique email address |
| **Build errors after git pull** | Run `flutter pub get` and `flutter clean` then `START_APP.bat` |

Check **`run_log.txt`** (created by batch scripts) for Flutter error details.

---

## Limitations & Future Work

| Current limitation | Possible improvement |
|--------------------|----------------------|
| Plain-text passwords in MySQL | `password_hash()` / bcrypt in PHP |
| No JWT/session tokens on API | Token-based auth middleware |
| Assignments: view only for students | Student submission upload + file storage |
| Attendance not linked to student login | QR check-in per student |
| Admin analytics are illustrative | Real charts from SQL aggregates |
| Localhost only | Deploy API to cloud; use HTTPS |
| Push notifications | Firebase Cloud Messaging |

---

## References

- [Adama Science and Technology University (ASTU)](https://www.astu.edu.et/)  
- [Flutter documentation](https://docs.flutter.dev/)  
- [XAMPP documentation](https://www.apachefriends.org/docs/)  
- [Provider package](https://pub.dev/packages/provider)  

---

## License

This project was developed as an academic submission for **Adama Science and Technology University**.  
Use and modification are intended for educational purposes unless otherwise agreed with the department.

---

## Quick Links

| Document | Purpose |
|----------|---------|
| [SETUP_XAMPP.md](SETUP_XAMPP.md) | Detailed XAMPP + MySQL setup |
| [SETUP_FOR_FRIENDS.md](SETUP_FOR_FRIENDS.md) | Short guide for teammates |
| [PROJECT_STATUS.md](PROJECT_STATUS.md) | Feature checklist vs MySQL |
| [PRESENTATION.md](PRESENTATION.md) | Demo script notes |
| [QUICK_START.txt](QUICK_START.txt) | One-page cheat sheet |

---

**ASTU Smart Campus Companion** — *Connecting students, faculty, and administration through one digital platform.*
