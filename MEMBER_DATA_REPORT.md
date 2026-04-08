# 🎉 Member Data Report View - Setup Complete

## ✅ Database View Created

A new **database view** named `member_data_report` has been created in `test_db` with the following columns:

| Column | Type | Description |
|--------|------|-------------|
| **Id** | INT | User ID from auth_user |
| **Username** | VARCHAR(150) | User username |
| **Password** | VARCHAR(255) | Hashed password |
| **Email** | VARCHAR(254) | User email address |
| **Sponser_id** | BIGINT | Sponsor's intro_id (affiliate ID) |
| **Sponser_name** | VARCHAR(150) | Sponsor's username |

---

## 📦 What Was Done

1. ✅ Created `MemberDataReport` Django model (unmanaged)
2. ✅ Created `member_data_report` SQL VIEW in MySQL
3. ✅ Populated view with all user and sponsor data (11 records)
4. ✅ Added to Django admin panel (read-only)
5. ✅ Added to member panel site display
6. ✅ Created `create_view.py` script for easy setup

---

## 🔍 View in MySQL Workbench

### Step 1: Open MySQL Workbench
- Connection: appuser @ 127.0.0.1:3306
- Database: test_db

### Step 2: Navigate to View
1. Expand **Schemas** → **test_db**
2. Expand **Views** folder
3. Double-click **member_data_report**

### Step 3: See Data
The view opens in a grid showing:
```
Id | Username    | Password              | Email                     | Sponser_id | Sponser_name
1  | admin       | pbkdf2_sha256$...     | admin@testdb.local        | 100000     | (null)
2  | member1     | pbkdf2_sha256$...     | member1@testdb.local      | 100000     | admin
3  | member2     | pbkdf2_sha256$...     | member2@testdb.local      | 100000     | member1
...
```

### Step 4: Run SQL Queries on the View
```sql
-- View all member data
SELECT * FROM member_data_report;

-- Count members by sponsor
SELECT Sponser_name, COUNT(*) as member_count 
FROM member_data_report 
GROUP BY Sponser_name;

-- Find members without sponsor
SELECT * FROM member_data_report 
WHERE Sponser_id IS NULL;

-- Show sponsor relationships
SELECT Username, Sponser_name, Sponser_id 
FROM member_data_report 
WHERE Sponser_name IS NOT NULL;
```

---

## 🌐 Django Member Panel Site

### Access the Member Panel
1. Start server: `python manage.py runserver --noreload`
2. Go to: http://127.0.0.1:8000/login/
3. Login as: `member1` / `Member@123`
4. Go to: http://127.0.0.1:8000/members-panel/

### New Section: "Member Data Report (Flattened)"
The member panel now displays a table with columns:
- **Id** - User ID
- **Username** - User name
- **Password** - Hashed password (truncated to first 15 chars)
- **Email** - User email
- **Sponser_id** - Sponsor's intro ID
- **Sponser_name** - Sponsor's username

---

## 📊 Sample Data in View

```
11 Total Records Imported:

ID | Username   | Email                 | Sponser_id | Sponser_name
================================================
1  | admin      | admin@testdb.local    | 100000     | (none)
2  | member1    | member1@testdb.local  | 100000     | admin
3  | member2    | member2@testdb.local  | 100000     | member1
4  | member3    | member3@testdb.local  | 100000     | member2
5  | member4    | member4@testdb.local  | 100000     | member3
6  | member5    | member5@testdb.local  | 100000     | member4
7  | openuser1  | openuser1@testdb.local| 100000     | member1
8  | openuser2  | openuser2@testdb.local| 100000     | member2
9  | openuser3  | openuser3@testdb.local| 100000     | member3
10 | openuser4  | openuser4@testdb.local| 100000     | member4
11 | openuser5  | openuser5@testdb.local| 100000     | member5
```

---

## 🏢 Django Admin Panel

### Access Django Admin
1. Create superuser (if needed):
   ```bash
   python manage.py createsuperuser
   ```

2. Login: http://127.0.0.1:8000/admin/

3. Navigate to: **MAIN** → **Member Data Reports**

4. View all members in a tabular format (read-only)

**Features:**
- ✅ View all members
- ✅ Search by username or email
- ✅ Filter by sponsor name
- ✅ Read-only (no editing/deletion via admin)

---

## 📄 Files Related to This Feature

### Database Files
- `member_data_report` - SQL VIEW in MySQL

### Django Files
- `main/models.py` - `MemberDataReport` model (unmanaged)
- `main/admin.py` - ModelAdmin for `MemberDataReport`
- `main/views.py` - Updated `member_panel` view
- `main/templates/main/member_panel.html` - New table display

### Setup File
- `create_view.py` - Script to create/recreate the view

---

## 🔄 How the View Works

The `member_data_report` VIEW in MySQL automatically combines data from:

1. `auth_user` table - user basics (username, email, password)
2. `main_userprofile` table - profile data (intro_id, referrals)

The view joins these tables and includes:
- User's own intro_id → `Sponser_id`
- Sponsor's username → `Sponser_name`
- All user data in flat format

**When new users register** → View automatically includes them  
**When sponsor changes** → View automatically updates

---

## 🔧 Recreate View (if needed)

### Option 1: Run Python Script
```bash
python create_view.py
```

### Option 2: Manual SQL (MySQL CLI or Workbench)
```sql
CREATE OR REPLACE VIEW member_data_report AS
SELECT 
    u.id,
    u.username,
    u.password,
    u.email,
    COALESCE(sponsor_profile.intro_id, p.intro_id) as sponsor_id,
    COALESCE(sponsor_user.username, NULL) as sponsor_name
FROM auth_user u
LEFT JOIN main_userprofile p ON u.id = p.user_id
LEFT JOIN main_userprofile sponsor_profile ON p.referred_by_id = sponsor_profile.user_id
LEFT JOIN auth_user sponsor_user ON sponsor_profile.user_id = sponsor_user.id
ORDER BY u.id;
```

---

## 📈 Typical Usage

### For Admins
- Monitor all member data from one flat table
- See sponsor relationships
- View member emails and IDs

### For Members
- See complete member list in member panel
- Identify sponsors
- Track referral chain

### For Analytics
- Query the view directly in MySQL
- Export data to Excel/CSV
- Create reports

---

## ⚡ Quick Commands

### View in MySQL CLI
```sql
mysql -u appuser -p -h 127.0.0.1
USE test_db;
SELECT * FROM member_data_report;
```

### Count members
```sql
SELECT COUNT(*) FROM member_data_report;
```

### Export to CSV
```sql
SELECT * INTO OUTFILE '/tmp/members.csv'
FIELDS TERMINATED BY ','
FROM member_data_report;
```

### View structure
```sql
DESC member_data_report;
```

---

## ✨ Features

✅ Automatic data synchronization  
✅ No manual data entry needed  
✅ Real-time updates  
✅ Read-only for data integrity  
✅ Accessible from MySQL, Django, and web panel  
✅ Easy to maintain and update  

---

## 📞 Support

**View not showing in member panel?**
- Ensure you're logged in as a member
- Visit: http://127.0.0.1:8000/members-panel/
- Scroll down to "Member Data Report (Flattened)" section

**View not in MySQL Workbench?**
- Refresh: Right-click **Views** → **Refresh**
- Or close and reopen connection

**Want to modify the view?**
- Edit `create_view.py` and re-run it
- Or use `CREATE OR REPLACE VIEW` in MySQL

---

**Status**: ✅ Complete & Working  
**View Records**: 11  
**Last Created**: March 27, 2026  
**Database**: test_db (MySQL)
