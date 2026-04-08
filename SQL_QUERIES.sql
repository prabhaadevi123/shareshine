-- Into ID - MySQL Database Queries
-- Use these queries to inspect and verify data in MySQL Workbench or MySQL CLI

-- =====================================================
-- DATABASE INFORMATION
-- =====================================================

-- Database Configuration
-- Host: 127.0.0.1
-- Port: 3306
-- Database: test_db
-- User: appuser
-- Password: StrongPass123!

-- =====================================================
-- CORE TABLES - USER DATA
-- =====================================================

-- View all database tables
SHOW TABLES;

-- Get full table structure with column info
DESCRIBE auth_user;
DESCRIBE main_userprofile;
DESCRIBE main_membersessionlock;

-- =====================================================
-- USER ACCOUNTS (auth_user table)
-- =====================================================

-- All registered users
SELECT 
    id,
    username,
    email,
    is_staff,
    is_active,
    is_superuser,
    date_joined
FROM auth_user
ORDER BY date_joined DESC;

-- User count by status
SELECT 
    COUNT(*) as total_users,
    SUM(CASE WHEN is_active = 1 THEN 1 ELSE 0 END) as active_users,
    SUM(CASE WHEN is_superuser = 1 THEN 1 ELSE 0 END) as superusers
FROM auth_user;

-- =====================================================
-- USER PROFILES (main_userprofile table)
-- =====================================================

-- All user profiles with their user IDs
SELECT 
    u.id AS user_id,
    u.username,
    u.email,
    p.mobile_no,
    p.display_password AS password,
    p.role AS account_type,
    p.registered_at
FROM main_userprofile p
LEFT JOIN auth_user u ON p.user_id = u.id
ORDER BY p.registered_at DESC;

-- User count by account type
SELECT 
    role AS account_type,
    COUNT(*) as count
FROM main_userprofile
GROUP BY role
ORDER BY count DESC;

-- =====================================================
-- REFERRAL CHAIN / SPONSOR HIERARCHY
-- =====================================================

-- View referral chain (user → sponsor)
SELECT 
    u.id as user_id,
    u.username as user_name,
    sponsor.user_id as sponsor_user_id,
    r.username as sponsor_name,
    p.display_password as password,
    p.role as account_type,
    p.registered_at
FROM main_userprofile p
LEFT JOIN auth_user u ON p.user_id = u.id
LEFT JOIN main_userprofile sponsor ON p.referred_by_id = sponsor.user_id
LEFT JOIN auth_user r ON sponsor.user_id = r.id
ORDER BY p.registered_at DESC;

-- Direct referrals for a specific user (by sponsor user_id)
-- Replace 1 with an actual sponsor user_id
SELECT 
    u.username,
    u.id AS user_id,
    p.display_password AS password,
    p.role AS account_type,
    p.registered_at
FROM main_userprofile p
LEFT JOIN auth_user u ON p.user_id = u.id
LEFT JOIN main_userprofile sponsor ON p.referred_by_id = sponsor.user_id
WHERE sponsor.user_id = 1
ORDER BY p.registered_at;

-- Referral network depth (how many levels deep)
SELECT 
    u.username,
    u.id AS user_id,
    COUNT(DISTINCT r1.user_id) as direct_referrals,
    COUNT(DISTINCT r2.user_id) as indirect_referrals
FROM main_userprofile p
LEFT JOIN auth_user u ON p.user_id = u.id
LEFT JOIN main_userprofile r1 ON r1.referred_by_id = p.user_id
LEFT JOIN main_userprofile r2 ON r2.referred_by_id = r1.user_id
GROUP BY p.user_id, u.username, u.id
HAVING direct_referrals > 0 OR indirect_referrals > 0
ORDER BY direct_referrals DESC;

-- =====================================================
-- MEMBER SESSION MANAGEMENT
-- =====================================================

-- Active member sessions
SELECT 
    m.id,
    u.username,
    m.started_at,
    m.updated_at
FROM main_membersessionlock m
LEFT JOIN auth_user u ON m.active_member_id = u.id;

-- =====================================================
-- ADVANCED QUERIES
-- =====================================================

-- Members vs Open Users breakdown
SELECT 
    p.role AS account_type,
    COUNT(*) as count,
    GROUP_CONCAT(DISTINCT u.username) as users
FROM main_userprofile p
LEFT JOIN auth_user u ON p.user_id = u.id
GROUP BY p.role;

-- User ID statistics
SELECT 
    MIN(u.id) as min_user_id,
    MAX(u.id) as max_user_id,
    COUNT(DISTINCT u.id) as unique_user_ids,
    COUNT(*) as total_users
FROM main_userprofile p
LEFT JOIN auth_user u ON p.user_id = u.id;

-- Recent registrations (last 10)
SELECT 
    u.username,
    u.id AS user_id,
    p.role AS account_type,
    p.registered_at
FROM main_userprofile p
LEFT JOIN auth_user u ON p.user_id = u.id
ORDER BY p.registered_at DESC
LIMIT 10;

-- Users with referral info
SELECT 
    u.username,
    u.email,
    u.id AS user_id,
    p.mobile_no,
    p.display_password AS password,
    p.role AS account_type,
    CASE WHEN p.referred_by_id IS NULL THEN 'Direct' ELSE 'Referred' END as registration_type,
    p.registered_at
FROM main_userprofile p
LEFT JOIN auth_user u ON p.user_id = u.id
ORDER BY 
    CASE WHEN p.referred_by_id IS NULL THEN 0 ELSE 1 END,
    p.registered_at DESC;

-- =====================================================
-- DATA CLEANUP / MAINTENANCE
-- =====================================================

-- Count total records
SELECT 
    'auth_user' as table_name,
    COUNT(*) as record_count
FROM auth_user
UNION ALL
SELECT 
    'main_userprofile',
    COUNT(*)
FROM main_userprofile
UNION ALL
SELECT 
    'main_membersessionlock',
    COUNT(*)
FROM main_membersessionlock;

-- Find orphaned user profiles (profile without user)
SELECT 
    p.id,
    p.user_id,
    u.id AS linked_user_id
FROM main_userprofile p
LEFT JOIN auth_user u ON p.user_id = u.id
WHERE u.id IS NULL;

-- Find users without profiles
SELECT 
    u.id,
    u.username,
    u.email
FROM auth_user u
LEFT JOIN main_userprofile p ON u.id = p.user_id
WHERE p.id IS NULL;

-- =====================================================
-- PERFORMANCE CHECKS
-- =====================================================

-- Check index usage
SHOW INDEX FROM auth_user;
SHOW INDEX FROM main_userprofile;

-- Check table sizes
SELECT 
    TABLE_NAME,
    ROUND(((data_length + index_length) / 1024 / 1024), 2) as size_mb
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_SCHEMA = 'test_db'
ORDER BY (data_length + index_length) DESC;

-- =====================================================
-- MYSQL CLI QUICK COMMANDS
-- =====================================================

/*
Connect to the database:
  mysql -u appuser -p -h 127.0.0.1 test_db
  
  Password: StrongPass123!

View table structure:
  DESC main_userprofile;

View all data in a table:
  SELECT * FROM main_userprofile;

Count rows:
  SELECT COUNT(*) FROM auth_user;

Export to CSV:
  SELECT * INTO OUTFILE '/tmp/users.csv'
  FIELDS TERMINATED BY ','
  ENCLOSED BY '"'
  FROM auth_user;

Import from CSV:
  LOAD DATA LOCAL INFILE '/tmp/users.csv'
  INTO TABLE auth_user
  FIELDS TERMINATED BY ','
  ENCLOSED BY '"';
*/
