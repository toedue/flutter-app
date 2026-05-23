# ASTU Smart Campus Companion

## Run the app (easiest — 2 ways)

### Way 1 — Double-click (no VS Code needed)

1. Double-click **`START_APP.bat`** (keeps the window open) or **`RUN_APP.bat`**.
2. **Do not close** the black window — wait 1–3 minutes.
3. Chrome opens with the app → log in with demo accounts below.

If it fails, open **`run_log.txt`** in this folder to see the error.

### Way 2 — VS Code / Cursor

1. Open this folder in VS Code or Cursor.
2. Install extensions when prompted: **Dart** and **Flutter**.
3. Press **F5** (or Run → **Run ASTU Campus (Chrome)**).
4. Chrome opens with the app.

**While the app is running**

| Key | Action |
|-----|--------|
| `r` | Refresh after code changes |
| `q` | Quit |

**Presentation tip:** Press **F11** in Chrome for full screen.

---

## Demo logins (password for all: `astu123`)

| Role | Email |
|------|--------|
| Student | `student@astu.edu.et` |
| Instructor | `instructor@astu.edu.et` |
| Admin | `admin@astu.edu.et` |

Or tap **Student / Instructor / Admin** on the login screen.

---

## What to show your instructor

1. **Student** — Home, Schedule, Alerts, Campus map, Directory  
2. **Instructor** — Assignments, Attendance, Post announcement  
3. **Admin** — Users, Analytics, Announcements  

---

## Share with teammates (other PCs)

1. Send them the project (**GitHub clone** or **ZIP**).
2. They install Flutter once: see **`SETUP_FOR_FRIENDS.md`**.
3. They double-click **`START_APP.bat`** — same as you.

Password for everyone: **`astu123`**

---

## If something goes wrong

- **Flutter not found:** Install Flutter to `C:\flutter\flutter_windows_3.44.0-stable\flutter` or edit paths in `.vscode/settings.json` and `RUN_APP.bat`.
- **Chrome does not open:** Run in terminal: `flutter devices` — you should see `chrome`.
- **Map is blank:** Tap **Open full Google Maps** (needs internet).

---

## Project folder

Open this folder in VS Code:

`C:\Users\Hp\Desktop\mmm\Mobile_App_proj`
