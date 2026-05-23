# Presentation guide (≈5 minutes)

## Before class

1. Double-click **`START_APP.bat`** — test once at home.
2. Press **F11** in Chrome for full screen.
3. Have internet ON (for campus map).
4. Password for all accounts: **`astu123`**

---

## What works (demo checklist)

| Feature | Student | Instructor | Admin |
|---------|---------|------------|-------|
| Login / roles | ✅ | ✅ | ✅ |
| Dashboard | ✅ | ✅ | ✅ |
| Timetable | ✅ | ✅ | — |
| Announcements | ✅ read | ✅ post | ✅ moderate |
| Campus map (ASTU Google Maps) | ✅ | — | ✅ |
| Staff directory | ✅ | ✅ | ✅ |
| Academic calendar | ✅ | — | — |
| Assignments | — | ✅ create/list | — |
| Attendance | — | ✅ take/save | — |
| Student list | — | ✅ | — |
| User management | — | — | ✅ |
| Analytics | — | — | ✅ |

*Data is demo/mock — say: “Production would connect to university API.”*

---

## Suggested demo flow

### 1. Student (90 sec)

- Tap **Student** on login.
- **Home:** stats, today’s schedule, announcements.
- **Schedule:** change day chips, tap a class.
- **Alerts:** tap announcement, mark read.
- **Campus:** scroll map → buildings → **Open full Google Maps**.
- **Profile:** show student info.

### 2. Instructor (90 sec)

- Sign out → tap **Instructor**.
- **Assignments:** show list → **New** → create one.
- **Attendance:** pick CSE 302 → toggle students → **Save**.
- **Announce:** post a short alert.
- **Students:** show class list.

### 3. Admin (60 sec)

- Sign out → tap **Admin**.
- **Users:** list accounts.
- **Content:** pin/delete announcement (optional).
- **Analytics:** usage bars + findings.

### Closing line

> “We studied real campus pain points—missed alerts, hard-to-find offices, scattered schedules—and built one mobile app with role-based access for students, instructors, and admins.”

---

## If something breaks live

| Issue | Fix |
|-------|-----|
| App won’t start | Run `START_APP.bat` again |
| Map blank | Tap **Open full Google Maps** |
| UI looks old | Press **R** in terminal (full restart) |
| Wrong role | Profile → Sign out |

---

## Quick logins

| Role | Email |
|------|--------|
| Student | student@astu.edu.et |
| Instructor | instructor@astu.edu.et |
| Admin | admin@astu.edu.et |
