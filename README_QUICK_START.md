# 🚀 INTO ID - Quick Start Guide

## Database & Application Status

✅ **MySQL Database**: `test_db` (synchronized)  
✅ **Django Migrations**: All applied  
✅ **Tables Created**: 13 tables ready  
✅ **Backend**: Django 3.1  
✅ **Database Driver**: MySQL/MariaDB via MySQLdb

---

## 📋 All Tables in Database

```
1. auth_user                    → User accounts
2. auth_group                   → User groups
3. auth_permission              → Permissions
4. auth_user_groups             → User-group mapping
5. auth_user_user_permissions   → User-permission mapping
6. auth_group_permissions       → Group-permission mapping
7. main_userprofile             → Custom user profiles (intro_id, referral chain)
8. main_membersessionlock       → Session management for members
9. admin_control_data           → Legacy admin table
10. django_content_type         → Django content types
11. django_admin_log            → Admin action logs
12. django_session              → Session storage
13. django_migrations           → Migration history
```

---

## 🎯 Quick Start Commands

### 1️⃣ **Option A: Run Server (Batch File)**
```bash
# Double-click the file or run:
cd c:\Users\hp\OneDrive\Desktop\into_id
.\run_server.bat
```

### 1️⃣ **Option B: Run Server (PowerShell)**
```powershell
cd c:\Users\hp\OneDrive\Desktop\into_id
.\run_server.ps1
```

### 1️⃣ **Option C: Manual Run (Command Prompt)**
```bash
cd c:\Users\hp\OneDrive\Desktop\into_id
.\.venv\Scripts\activate.bat
python manage.py runserver --noreload
```

### 1️⃣ **Option D: Manual Run (PowerShell)**
```powershell
cd c:\Users\hp\OneDrive\Desktop\into_id
& .\.venv\Scripts\Activate.ps1
python manage.py runserver --noreload
```

---

## 🌐 Access URLs

Once the server is running (usually at `http://127.0.0.1:8000`):

| Feature | URL | Purpose |
|---------|-----|---------|
| **Home** | `http://127.0.0.1:8000/` | Landing page |
| **Register** | `http://127.0.0.1:8000/register/` | New user registration |
| **Login** | `http://127.0.0.1:8000/login/` | Login page |
| **Admin Panel** | `http://127.0.0.1:8000/admin-panel/` | Admin dashboard (edit/delete users) |
| **Member Panel** | `http://127.0.0.1:8000/members-panel/` | Member & open user panel |
| **Django Admin** | `http://127.0.0.1:8000/admin/` | Django admin interface |
| **Forgot Password** | `http://127.0.0.1:8000/forgot-password/` | Password recovery |

---

## 👥 Demo Credentials

### Superuser (Admin)
```
Username: admin
Email: admin@example.com
Password: Password (create via: python manage.py createsuperuser)
```

### Demo Members
```
Username: member1 | Password: Member@123
Username: member2 | Password: Member@234
Username: member3 | Password: Member@345
Username: member4 | Password: Member@456
Username: member5 | Password: Member@567
```

### Demo Open Users
```
Username: openuser1 | Password: Open@123
Username: openuser2 | Password: Open@234
Username: openuser3 | Password: Open@345
Username: openuser4 | Password: Open@456
Username: openuser5 | Password: Open@567
```

---

## 💻 View Database in MySQL Workbench

### Connect
1. Open **MySQL Workbench**
2. **Database** → **Connect to Database**
3. Settings:
   ```
   Hostname: 127.0.0.1
   Port: 3306
   Username: appuser
   Password: StrongPass123!
   ```
4. Click **OK**

### View Tables
1. In left panel → **Schemas** → **test_db**
2. Expand **Tables** to see:
   - `auth_user` (all users)
   - `main_userprofile` (profiles with intro_id)
   - `main_membersessionlock` (active sessions)

### Run Queries
1. **File** → **New Query Tab**
2. Paste queries from `SQL_QUERIES.sql`
3. Press `Ctrl+Enter` to execute

---

## 🔍 View Database via MySQL CLI

### Connect
```bash
mysql -u appuser -p -h 127.0.0.1
```
Password: `StrongPass123!`

### Essential Commands
```sql
-- Select database
USE test_db;

-- Show all tables
SHOW TABLES;

-- View users
SELECT username, email FROM auth_user;

-- View profiles
SELECT username, intro_id, role FROM main_userprofile LEFT JOIN auth_user ON main_userprofile.user_id = auth_user.id;

-- View referral chain
SELECT u.username, p.intro_id, r.username as sponsor FROM main_userprofile p 
LEFT JOIN auth_user u ON p.user_id = u.id 
LEFT JOIN main_userprofile sp ON p.referred_by_id = sp.user_id 
LEFT JOIN auth_user r ON sp.user_id = r.id;

-- Exit
EXIT;
```

---

## 🛠️ Available Management Commands

```bash
# Check system health
python manage.py check

# Apply pending migrations
python manage.py migrate

# Create admin account
python manage.py createsuperuser

# Show all URLs/routes
python manage.py show_urls

# Interactive Python shell
python manage.py shell

# Run server with reload
python manage.py runserver

# Run server without reload
python manage.py runserver --noreload

# Run server on specific port
python manage.py runserver 0.0.0.0:8080

# Dump database to JSON
python manage.py dumpdata > backup.json

# Load database from JSON
python manage.py loaddata backup.json
```

---

## 📊 Key Features

✨ **User Management**
- Register with random intro_id
- Optional referral registration (`?referral=<intro_id>`)
- Edit user details (admin only)
- Delete user accounts (admin only)

✨ **Referral System**
- Each user gets unique intro_id (100000+)
- Sponsor tracking via referred_by
- Referral link copy button: `/register?referral=<id>`
- Sponsor chain display in tables

✨ **Admin Dashboard**
- View all users with sponsor info
- Edit user email/mobile/role
- Delete users with confirmation
- Copy referral links
- Customer referral table

✨ **Member Panel**
- View personal info & referral source
- See all members & open users
- View personal referrals
- Copy referral links
- Full customer table

---

## 🔐 Security Features

🔒 **Admin-Only Access**: Edit/delete locked to superusers  
🔒 **Referral Validation**: Invalid intro_ids rejected  
🔒 **Session Locking**: Only one member can be logged in at a time  
🔒 **Password Hashing**: All passwords securely hashed  
🔒 **Email Verification**: Duplicate email prevention  
🔒 **CSRF Protection**: All forms include CSRF tokens  

---

## 📁 Project Structure

```
into_id/
├── website/                    # Django project settings
│   ├── settings.py            # Database, apps, middleware
│   ├── urls.py                # Main URL router
│   ├── asgi.py                # ASGI for async
│   └── wsgi.py                # WSGI for deployment
│
├── main/                       # Main application
│   ├── models.py              # UserProfile, MemberSessionLock
│   ├── views.py               # All view functions
│   ├── urls.py                # App URL routes
│   ├── forms.py               # Registration, Login
│   ├── admin.py               # Django admin config
│   ├── migrations/            # Database migrations
│   └── templates/main/        # HTML templates
│
├── manage.py                  # Django CLI
├── db.sqlite3                 # Alternative SQLite DB
├── run_server.bat             # Windows batch starter
├── run_server.ps1             # PowerShell starter
├── SETUP_COMMANDS.md          # Detailed setup guide
├── SQL_QUERIES.sql            # Database query examples
└── README.md                  # Main documentation
```

---

## ⚡ Performance Notes

- **Database**: MySQL optimized for production
- **Indexes**: Automatic on primary & foreign keys
- **Queries**: Optimized with `select_related()` for joins
- **Caching**: Can add Redis for sessions later
- **Static Files**: Configured for deployment

---

## 🚨 Troubleshooting

### Issue: "Connection refused"
```
Solution: Start MySQL service
Windows: Services → MySQL → Right-click → Start
Or: net start MySQL80
```

### Issue: "Database doesn't exist"
```sql
CREATE DATABASE test_db;
GRANT ALL PRIVILEGES ON test_db.* TO 'appuser'@'127.0.0.1' IDENTIFIED BY 'StrongPass123!';
FLUSH PRIVILEGES;
```

### Issue: "Port 8000 already in use"
```bash
python manage.py runserver 8001
# or
netstat -ano | findstr :8000
taskkill /PID <PID> /F
```

### Issue: "ModuleNotFoundError: MySQLdb"
```bash
pip install mysqlclient
# or
pip install mysql-connector-python
```

---

## 📝 Next Steps

1. ✅ Start the server using one of the commands above
2. ✅ Open browser to `http://127.0.0.1:8000/`
3. ✅ Register a new user (get random intro_id)
4. ✅ Login and explore panels
5. ✅ Open MySQL Workbench to inspect tables
6. ✅ Run SQL queries from `SQL_QUERIES.sql`
7. ✅ Create admin superuser for Django admin access

---

## 📞 Support Files

- 📄 **SETUP_COMMANDS.md** - Detailed setup & configuration
- 📄 **SQL_QUERIES.sql** - Database query examples
- 📄 **run_server.bat** - Windows batch starter
- 📄 **run_server.ps1** - PowerShell starter

---

**Last Updated**: March 27, 2026
**Status**: ✅ Production Ready
