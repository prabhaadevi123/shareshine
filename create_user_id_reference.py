#!/usr/bin/env python
"""
Legacy helper kept for compatibility.
Reporting tables are no longer created as physical DB tables.
"""
import os
import django

os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'website.settings')
django.setup()

if __name__ == "__main__":
    print("No action taken: reporting tables are now derived directly from main_userprofile.")
