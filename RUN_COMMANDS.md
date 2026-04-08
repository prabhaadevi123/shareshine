# INTO ID - RUN COMMANDS

## 🎯 FASTEST WAY TO START

### Windows (Double-click one of these):
```
.\run_server.bat
```
or
```
.\run_server.ps1
```

---

## 📟 COMMAND LINE STEPS

### Step 1: Open Terminal
Press `Win + R` → type `cmd` → Enter

### Step 2: Navigate to Project
```bash
cd c:\Users\hp\OneDrive\Desktop\into_id
```

### Step 3: Activate Virtual Environment
```bash
.\.venv\Scripts\activate.bat
```

### Step 4: Run Django Server
```bash
python manage.py runserver --noreload
```

### Expected Output:
```
Watching for file changes with StatReloader
Performing system checks...

System check identified no issues (0 silenced).
March 27, 2026 - 15:23:45
Django version 3.1, using settings 'website.settings'
Starting development server at http://127.0.0.1:8000/
Quit the server with CTRL-BREAK.
```

### Step 5: Click Link or Open Browser
```
http://127.0.0.1:8000/
```

---

## 📍 URLS TO VISIT

| Action | URL | Notes |
|--------|-----|-------|
| Home | `http://127.0.0.1:8000/` | Landing page |
| Register | `http://127.0.0.1:8000/register/` | Get random intro_id |
| Login | `http://127.0.0.1:8000/login/` | Use demo credentials |
| Admin | `http://127.0.0.1:8000/admin-panel/` | Admin only |
| Members | `http://127.0.0.1:8000/members-panel/` | View referral table |
| Django Admin | `http://127.0.0.1:8000/admin/` | Create superuser first |

---

## 🔌 MySQL WORKBENCH

### Connect to Database
1. Open MySQL Workbench
2. New Database Connection
3. Connection Name: `into_id`
4. Host: `127.0.0.1`
5. Port: `3306`
6. User: `appuser`
7. Password: `StrongPass123!`
8. Default Schema: `test_db`
9. Click **Test Connection** → **OK**

### View Tables
1. Right-click connection → **Manage Connection**
2. Or click connection in **SQL Connections**
3. Expand **Schemas** → **test_db** → **Tables**
4. Double-click table to view data

---

## 🗄️ MYSQL CLI

### Connect
```bash
mysql -u appuser -p -h 127.0.0.1
```
Then enter password: `StrongPass123!`

### View All Users
```sql
USE test_db;
SELECT id, username, email FROM auth_user;
```

### View User Profiles
```sql
SELECT u.username, p.intro_id, p.role FROM main_userprofile p
LEFT JOIN auth_user u ON p.user_id = u.id;
```

### View Referral Chain
```sql
SELECT 
    u.username, 
    p.intro_id, 
    r.username as sponsor,
    p.registered_at
FROM main_userprofile p 
LEFT JOIN auth_user u ON p.user_id = u.id 
LEFT JOIN main_userprofile sp ON p.referred_by_id = sp.user_id 
LEFT JOIN auth_user r ON sp.user_id = r.id
ORDER BY p.registered_at DESC;
```

---

## 👥 TEST ACCOUNTS

### Member Accounts
```
member1 / Member@123
member2 / Member@234
member3 / Member@345
member4 / Member@456
member5 / Member@567
```

### Open User Accounts
```
openuser1 / Open@123
openuser2 / Open@234
openuser3 / Open@345
openuser4 / Open@456
openuser5 / Open@567
```

### Admin/Superuser
Create with:
```bash
python manage.py createsuperuser
```

---

## 🔄 COMPLETE FLOW

```bash
# 1. Open terminal in project directory
cd c:\Users\hp\OneDrive\Desktop\into_id

# 2. Activate environment
.\.venv\Scripts\activate.bat

# 3. Apply migrations (if needed)
python manage.py migrate

# 4. Create superuser (first time only)
python manage.py createsuperuser

# 5. Start server
python manage.py runserver --noreload

# 6. Open browser
Start http://127.0.0.1:8000/

# 7. Register or login
# Use demo credentials or register new user

# 8. Stop server
# Press CTRL-C in terminal
```

---

## 🐛 QUICK HELP

### Server won't start?
```bash
# Check port is free
netstat -ano | findstr :8000

# If in use, kill it
taskkill /PID <PID> /F

# Or use different port
python manage.py runserver 8001
```

### MySQL not running?
```bash
# Start MySQL service
net start MySQL80

# Or via Services.msc
# Services → MySQL80 → Right-click → Start
```

### Need to reset database?
```bash
# Backup first
python manage.py dumpdata > backup.json

# Create fresh database
# DROP DATABASE test_db;
# CREATE DATABASE test_db;

# Migrate fresh
python manage.py migrate
```

---

## 📊 VERIFY EVERYTHING IS WORKING

After starting the server, check:

1. **Website loads**: http://127.0.0.1:8000/
2. **Registration works**: http://127.0.0.1:8000/register/
   - Fill form → random intro_id appears
   - Click Register → redirects to login
3. **Login works**: http://127.0.0.1:8000/login/
   - Use: member1 / Member@123
   - Click Login → redirects to panel
4. **Admin Panel**: http://127.0.0.1:8000/admin-panel/
   - Shows user table
   - Edit/Delete buttons visible
   - Copy Link button works
5. **Member Panel**: http://127.0.0.1:8000/members-panel/
   - Shows referral table
   - Copy Link buttons visible
6. **Database**: Open MySQL Workbench
   - Connect to `test_db`
   - View tables and data

---

Your application is ready! 🚀
