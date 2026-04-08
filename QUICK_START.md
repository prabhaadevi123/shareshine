# Quick Start Guide - Admin Panel

## One-Time Setup

```bash
# 1. Navigate to project directory
cd "c:\Users\hp\OneDrive\Desktop\into_id"

# 2. Activate virtual environment
.\.venv\Scripts\activate.ps1

# 3. Install dependencies (first time only)
pip install django mysqlclient

# 4. Run migrations
python manage.py migrate

# 5. Create superuser (first time only - or use existing credentials)
python manage.py createsuperuser
```

---

## Running the Server

```bash
# 1. Activate virtual environment
.\.venv\Scripts\activate.ps1

# 2. Start the development server
python manage.py runserver

# 3. Open browser and navigate to:
http://127.0.0.1:8000/
```

---

## Admin Login & Access Dashboard

1. **Go to**: http://127.0.0.1:8000/auth/login
2. **Login with**:
   - Username: `admin`
   - Password: `Admin@123`
3. **Access Dashboard**: http://127.0.0.1:8000/admin-panel

---

## What You'll See

✅ **Clean Admin Panel** with:
- No logo or "Datta Able" branding
- Menu shows "Dashboard" (not "Admin Dashboard")
- User Data table with columns:
  - S.no
  - Name
  - User_id (Intro ID)
  - Mobile
  - Email
  - Password (masked)
  - Registration_date_time
  - Actions (Edit/Delete buttons)

✅ **Table Features**:
- Column filtering inputs at the top
- Ascending sort by default
- 25 entries per page
- Real-time search across all columns
- Scrollbars only appear on the table (not on page)

---

## Troubleshooting Commands

```bash
# If server won't start - check for port conflicts
python manage.py runserver 8001  # Use different port

# If database issues
python manage.py migrate --run-syncdb

# If static files missing
python manage.py collectstatic --noinput

# Reset Django cache
python manage.py clear_cache

# Stop server - Press Ctrl+C in terminal
```

---

## Files Changed

- `main/templates/main/admin_panel.html` - Dashboard content
- `main/templates/main/tailpanel_base.html` - Layout & filters

All changes are **production-ready** and follow global standards.
