# XAMPP + MySQL setup (do this on your PC)

## Step 1 — Install XAMPP

1. Download: https://www.apachefriends.org/
2. Install to `C:\xampp`
3. Open **XAMPP Control Panel**
4. Click **Start** on **Apache** and **MySQL** (both green)

---

## Step 2 — Create the database

1. Browser: http://localhost/phpmyadmin
2. Click **New** (left side) → database name: **`astu_campus`** → Create
3. Click **`astu_campus`** in the left list (important!)
4. Click **Import** tab
5. Choose file: **`database/astu_campus_import.sql`** (NOT the old file if you got errors)
6. Click **Go**

You should see green messages and tables: `users`, `announcements`, `schedules`, etc.

**Ignore** red `#1046 No database selected` on the old `astu_campus.sql` — use `astu_campus_import.sql` instead.

---

## Step 3 — Copy the API to XAMPP

Double-click: **`COPY_API_TO_XAMPP.bat`**

Test in browser: http://127.0.0.1/astu_campus_api/ping.php  

You should see: `"success":true`

---

## Step 4 — Run the Flutter app

1. **Apache + MySQL** must stay running in XAMPP
2. Double-click **`START_APP.bat`**
3. Login: `student@astu.edu.et` / `astu123` (same for instructor & admin)

---

## If MySQL password is not empty

Edit `xampp_api/config.php`:

```php
define('DB_PASS', 'your_password');
```

Run **COPY_API_TO_XAMPP.bat** again after editing.

---

## Demo accounts (in MySQL)

| Role | Email | Password |
|------|--------|----------|
| Student | student@astu.edu.et | astu123 |
| Instructor | instructor@astu.edu.et | astu123 |
| Admin | admin@astu.edu.et | astu123 |

---

## Friends on another PC

They need the same 4 steps on **their** laptop (XAMPP + import SQL + copy API + run app).  
Share the whole project folder or GitHub repo.
