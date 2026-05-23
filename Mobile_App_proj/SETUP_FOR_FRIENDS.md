# How teammates run this app on another PC

Share the **project folder** with your friends. Each person installs Flutter **once** on their laptop, then runs the app the same way you do.

---

## Step 1 — Share the project

Pick **one** method:

### A) GitHub (best for teams)

1. Push your project to GitHub (you already use git).
2. Friend runs:
   ```powershell
   git clone <your-repo-url>
   cd Mobile_App_proj
   ```

### B) ZIP file (USB / Telegram / Drive)

1. Zip the folder `Mobile_App_proj`.
2. **Optional:** Delete these first to make the zip smaller (friends can recreate them):
   - `build`
   - `.dart_tool`
3. Friend unzips anywhere, e.g. `C:\Users\TheirName\Desktop\Mobile_App_proj`

**Do not share** passwords or private API keys — this project does not need any.

---

## Step 2 — Friend installs Flutter (one time, ~20 min)

1. Download: https://docs.flutter.dev/get-started/install/windows  
2. Extract the zip to: `C:\flutter\flutter`  
   (So this file exists: `C:\flutter\flutter\bin\flutter.bat`)
3. Add to PATH:
   - Windows search → **environment variables** → **Path** → **New**
   - Add: `C:\flutter\flutter\bin`
4. Open a **new** PowerShell and check:
   ```powershell
   flutter --version
   ```
5. Run:
   ```powershell
   flutter doctor
   flutter config --enable-web
   ```

---

## Step 3 — Friend runs the app

1. Open the project folder.
2. Double-click **`START_APP.bat`** (or **`RUN_APP.bat`**).
3. Wait 1–3 minutes → Chrome opens.
4. Login: tap **Student** / **Instructor** / **Admin**, or use password **`astu123`**.

---

## Step 4 — VS Code (optional)

1. Install **VS Code**.
2. Install extensions: **Dart** + **Flutter**.
3. **File → Open Folder** → select `Mobile_App_proj`.
4. Press **F5** → choose **Run ASTU Campus (Chrome)**.

If VS Code asks for Flutter SDK, point it to: `C:\flutter\flutter`

---

## Requirements on every PC

| Need | Why |
|------|-----|
| Windows 10/11 | Flutter + your project |
| Google Chrome | App runs in browser |
| Internet | Campus map |
| ~2 GB free disk | Flutter + build cache |

**Android phone is NOT required** for this demo (Chrome is enough).

---

## Troubleshooting

| Problem | Fix |
|---------|-----|
| Flutter not found | Install Flutter + add to PATH, restart PC |
| Chrome does not open | `flutter devices` should list `chrome` |
| Red errors in window | Open `run_log.txt` in the project folder |
| Old UI / bugs | Pull latest code from GitHub or get a new ZIP from you |

---

## Demo logins

| Role | Email | Password |
|------|--------|----------|
| Student | student@astu.edu.et | astu123 |
| Instructor | instructor@astu.edu.et | astu123 |
| Admin | admin@astu.edu.et | astu123 |
