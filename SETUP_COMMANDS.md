# Into ID - Setup & Running Commands

## Database Configuration
- **Engine**: MySQL/MariaDB
- **Database**: `test_db`
- **User**: `appuser`
- **Password**: `StrongPass123!`
- **Host**: `127.0.0.1`
- **Port**: `3306`

---

## Step 1: Activate Virtual Environment

### PowerShell
```powershell
& c:\Users\hp\OneDrive\Desktop\into_id\.venv\Scripts\Activate.ps1
```

### Command Prompt
```cmd
c:\Users\hp\OneDrive\Desktop\into_id\.venv\Scripts\activate.bat
```

---

## Step 2: Run Django Migrations (if needed)

```bash
cd c:\Users\hp\OneDrive\Desktop\into_id
python manage.py migrate
```

**Expected Output**: `No migrations to apply.` (already applied)

---

## Step 3: Create Superuser (Admin Account)

```bash
python manage.py createsuperuser
```

**Example**:
```
Username: admin
Email: admin@example.com
Password: Admin@123
Password (again): Admin@123
```

---

## Step 4: Run Django Development Server

### Option 1: Standard Server (with auto-reload)
```bash
python manage.py runserver
```

### Option 2: Without Reload (recommended while testing)
```bash
python manage.py runserver --noreload
```

**Expected Output**:
```
Starting development server at http://127.0.0.1:8000/
Quit the server with CTRL-BREAK.
```

---

## Step 5: Access the Application

| URL | Purpose |
|-----|---------|
| `http://127.0.0.1:8000/` | Home page |
| `http://127.0.0.1:8000/register/` | User registration |
| `http://127.0.0.1:8000/login/` | User login |
| `http://127.0.0.1:8000/admin/` | Django admin panel |
| `http://127.0.0.1:8000/admin-panel/` | Admin dashboard |
| `http://127.0.0.1:8000/members-panel/` | Member panel |

---

## Demo Credentials

### Members
- **member1** / `Member@123`
- **member2** / `Member@234`
- **member3** / `Member@345`
- **member4** / `Member@456`
- **member5** / `Member@567`

### Open Users
- **openuser1** / `Open@123`
- **openuser2** / `Open@234`
- **openuser3** / `Open@345`
- **openuser4** / `Open@456`
- **openuser5** / `Open@567`

---

## View MySQL Database & Tables

### Option 1: MySQL Command Line

```bash
# Connect to MySQL
mysql -u appuser -p -h 127.0.0.1
```

Password: `StrongPass123!`

```sql
-- List databases
SHOW DATABASES;

-- Select the database
USE test_db;

-- Show all tables
SHOW TABLES;

-- View UserProfile table structure
DESC main_userprofile;

-- View User table structure
DESC auth_user;

-- View UserProfile data
SELECT * FROM main_userprofile;

-- View User data
SELECT id, username, email FROM auth_user;

-- View referral chain
SELECT 
    u.id, 
    u.username, 
    p.intro_id, 
    p.referred_by_id,
    r.intro_id as sponsor_intro_id
FROM main_userprofile p
LEFT JOIN auth_user u ON p.user_id = u.id
LEFT JOIN main_userprofile r ON p.referred_by_id = r.user_id;
```

### Option 2: MySQL Workbench

1. Open **MySQL Workbench**
2. Click **Database** → **Connect to Database**
3. Enter credentials:
   - **Host**: `127.0.0.1`
   - **Port**: `3306`
   - **User**: `appuser`
   - **Password**: `StrongPass123!`
4. Click **OK**
5. In the **Schemas** panel, navigate to `test_db`
6. Expand tables to view:
   - `auth_user`
   - `main_userprofile`
   - `main_membersessionlock`
   - Other Django system tables

---

## All Database Tables

### Core Tables

| Table | Purpose |
|-------|---------|
| `auth_user` | Django user accounts |
| `main_userprofile` | User profile with intro_id, referred_by |
| `main_membersessionlock` | Member session management |

### Django System Tables

| Table | Purpose |
|-------|---------|
| `auth_group` | User groups/permissions |
| `auth_permission` | Permissions system |
| `django_content_type` | Content types for permissions |
| `django_session` | Session storage |
| `django_migrations` | Migration history |
| `django_admin_log` | Admin action logs |

---

## Key Database Columns

### `main_userprofile`
```sql
- user_id (FK → auth_user)
- mobile_no
- intro_id (unique intro code, randomly assigned)
- referred_by_id (FK → main_userprofile, sponsor chain)
- role (admin, member, open_user)
- registered_at (timestamp)
```

### `auth_user`
```sql
- id (primary key)
- username (unique)
- email (unique)
- password (hashed)
- is_staff, is_active, is_superuser (booleans)
```

---

## Useful Django Management Commands

```bash
# Check system configuration
python manage.py check

# Show all URLs
python manage.py show_urls

# Create database tables (initial setup)
python manage.py migrate

# Create new superuser
python manage.py createsuperuser

# Run interactive shell
python manage.py shell

# Collect static files
python manage.py collectstatic

# Make new migrations
python manage.py makemigrations

# Dump data to JSON (backup)
python manage.py dumpdata > backup.json

# Load data from JSON (restore)
python manage.py loaddata backup.json
```

---

## Troubleshooting

### Connection Refused
```
Error: Unable to connect to database at 127.0.0.1:3306
```
**Solution**: Ensure MySQL/MariaDB service is running
```bash
# Windows Services
# Open Services → Search "MySQL" → Right-click → Start

# Or via command line
net start MySQL80
```

### Permission Denied
```
Error: Access denied for user 'appuser'
```
**Solution**: Check credentials in `website/settings.py`

### Database Doesn't Exist
```sql
CREATE DATABASE test_db;
GRANT ALL PRIVILEGES ON test_db.* TO 'appuser'@'127.0.0.1' IDENTIFIED BY 'StrongPass123!';
FLUSH PRIVILEGES;
```

---

## Quick Start (One-liner Commands)

```bash
# Activate, migrate, and run server
& c:\Users\hp\OneDrive\Desktop\into_id\.venv\Scripts\Activate.ps1; cd c:\Users\hp\OneDrive\Desktop\into_id; python manage.py migrate; python manage.py runserver
```

---

## Testing API Endpoints

### Register (no auth needed)
```bash
curl -X POST http://127.0.0.1:8000/register/ -d "username=test&emailid=test@example.com&mobileno=9876543210&password=Test@123&date_time=2026-03-27T15:30"
```

### Login
```bash
curl -X POST http://127.0.0.1:8000/login/ -d "username=test&password=Test@123"
```

---

## Files Modified/Created

- `main/models.py` - UserProfile with intro_id, referral chain
- `main/views.py` - Admin panel, member panel, edit/delete users
- `main/forms.py` - Registration form with intro_id
- `main/urls.py` - URL routing with edit/delete endpoints
- `main/templates/` - Admin panel, member panel, edit/delete user templates
- `website/settings.py` - Database configuration (MySQL)

---

## Next Steps (Optional)

1. **API Documentation**: Install Django REST Framework and create API endpoints
2. **Advanced Reports**: Add more analytics to admin panel
3. **Email Notifications**: Setup email backend for password reset
4. **Two-Factor Authentication**: Add 2FA for enhanced security
5. **Export/Import**: Add CSV export for user data
