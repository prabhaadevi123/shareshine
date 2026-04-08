#!/usr/bin/env python
"""
VERIFICATION SCRIPT - Check if member_data_report is properly set up
Run this to verify all components are working correctly
"""

import os
import sys
import django

# Setup Django
os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'core.settings')
sys.path.insert(0, os.path.dirname(__file__))
django.setup()

from django.db import connection
from main.models import MemberDataReport, UserProfile
from django.contrib.auth.models import User

print("\n" + "="*70)
print("VERIFICATION CHECK - Member Data Report System")
print("="*70)

# 1. Check if view exists in database
print("\n1. Checking if view 'member_data_report' exists...")
with connection.cursor() as cursor:
    cursor.execute("""
        SELECT TABLE_NAME 
        FROM INFORMATION_SCHEMA.VIEWS 
        WHERE TABLE_SCHEMA = 'test_db' 
        AND TABLE_NAME = 'member_data_report'
    """)
    view_exists = cursor.fetchone()
    if view_exists:
        print("   ✓ View exists in database")
    else:
        print("   ✗ View NOT found - run: python create_view.py")

# 2. Check record count
print("\n2. Checking member count...")
try:
    member_count = MemberDataReport.objects.count()
    print(f"   ✓ Found {member_count} records in member_data_report view")
except Exception as e:
    print(f"   ✗ Error querying view: {e}")

# 3. Check Django model registration
print("\n3. Checking Django model registration...")
try:
    from main.admin import MemberDataReportAdmin
    print("   ✓ MemberDataReport registered in Django admin")
except Exception as e:
    print(f"   ✗ Error: {e}")

# 4. Sample data
print("\n4. Sample records from view:")
try:
    records = MemberDataReport.objects.all()[:3]
    if records:
        for r in records:
            sponsor = f"{r.sponsor_name} (ID: {r.sponsor_id})" if r.sponsor_name else "None"
            print(f"   • {r.username:15} | Sponsor: {sponsor}")
    else:
        print("   No records found")
except Exception as e:
    print(f"   ✗ Error: {e}")

# 5. Check user profile consistency
print("\n5. Checking user profile consistency...")
try:
    users_with_profile = UserProfile.objects.all().count()
    total_users = User.objects.all().count()
    print(f"   ✓ Users: {total_users}")
    print(f"   ✓ Profiles: {users_with_profile}")
    if users_with_profile == total_users:
        print("   ✓ All users have profiles")
    else:
        print(f"   ⚠ {total_users - users_with_profile} users missing profiles")
except Exception as e:
    print(f"   ✗ Error: {e}")

# 6. Check for orphaned users
print("\n6. Checking for users without sponsors (admin/founders)...")
try:
    admin_users = UserProfile.objects.filter(referred_by__isnull=True)
    print(f"   ✓ Found {admin_users.count()} founder users")
    for user in admin_users:
        print(f"     • {user.user.username} (intro_id: {user.intro_id})")
except Exception as e:
    print(f"   ✗ Error: {e}")

print("\n" + "="*70)
print("VERIFICATION COMPLETE")
print("="*70)
print("\n📖 Next steps:")
print("   1. python manage.py runserver --noreload")
print("   2. Visit http://127.0.0.1:8000/members-panel/")
print("   3. Look for 'Member Data Report (Flattened)' table")
print("\n" + "="*70 + "\n")
