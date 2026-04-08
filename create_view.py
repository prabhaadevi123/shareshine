#!/usr/bin/env python
"""
Script to create the member_data_report view in the database.
Run from project root: python create_view.py
"""
import os
import django

os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'website.settings')
django.setup()

from django.db import connection

sql_drop = "DROP VIEW IF EXISTS member_data_report;"
sql_create = """
CREATE VIEW member_data_report AS
SELECT
    u.id AS id,
    u.username AS username,
    u.password AS password,
    u.email AS email,
    COALESCE(sponsor_profile.intro_id, p.intro_id) AS sponsor_id,
    sponsor_user.username AS sponsor_name
FROM auth_user u
LEFT JOIN main_userprofile p ON u.id = p.user_id
LEFT JOIN main_userprofile sponsor_profile ON p.referred_by_id = sponsor_profile.id
LEFT JOIN auth_user sponsor_user ON sponsor_profile.user_id = sponsor_user.id;
"""

try:
    with connection.cursor() as cursor:
        cursor.execute(sql_drop)
        cursor.execute(sql_create)
        print("View 'member_data_report' created successfully.")
        
        # Verify the view
        cursor.execute("SELECT COUNT(*) FROM member_data_report;")
        count = cursor.fetchone()[0]
        print(f"View contains {count} records")
        
        # Show first few records
        cursor.execute("SELECT id, username, email, sponsor_id, sponsor_name FROM member_data_report LIMIT 3;")
        rows = cursor.fetchall()
        print("\nSample data:")
        for row in rows:
            print(f"   ID: {row[0]}, Username: {row[1]}, Email: {row[2]}, Sponsor ID: {row[3]}, Sponsor: {row[4]}")
except Exception as e:
    print(f"Error creating view: {e}")
    import traceback
    traceback.print_exc()
