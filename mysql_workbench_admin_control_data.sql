USE test_db;

-- =====================================================
-- OPTION 1: PREVIEW DATA ONLY
-- Run these SELECT queries if you want to show the data
-- in MySQL Workbench without changing any table.
-- =====================================================

SELECT
    ROW_NUMBER() OVER (ORDER BY u.id) AS sno,
    u.username AS name,
    p.mobile_no AS mobile,
    u.email AS email,
    COALESCE(p.display_password, '') AS password,
    p.registered_at AS registered_date_time,
    sponsor_user.id AS sponsor_id,
    sponsor_user.username AS sponsor_name
FROM test_db.main_userprofile p
INNER JOIN test_db.auth_user u ON u.id = p.user_id
LEFT JOIN test_db.main_userprofile sponsor_profile ON sponsor_profile.id = p.referred_by_id
LEFT JOIN test_db.auth_user sponsor_user ON sponsor_user.id = sponsor_profile.user_id
ORDER BY u.id;

SELECT
    id,
    mobile_no,
    role AS name,
    registered_at AS red_date_time,
    intro_id AS users_id
FROM test_db.main_userprofile
ORDER BY id;

-- Admins only
SELECT
    ROW_NUMBER() OVER (ORDER BY u.id) AS sno,
    u.username AS name,
    p.mobile_no AS mobile,
    u.email AS email,
    COALESCE(p.display_password, '') AS password,
    p.registered_at AS registered_date_time,
    sponsor_user.id AS sponsor_id,
    sponsor_user.username AS sponsor_name
FROM test_db.main_userprofile p
INNER JOIN test_db.auth_user u ON u.id = p.user_id
LEFT JOIN test_db.main_userprofile sponsor_profile ON sponsor_profile.id = p.referred_by_id
LEFT JOIN test_db.auth_user sponsor_user ON sponsor_user.id = sponsor_profile.user_id
WHERE p.role = 'admin'
ORDER BY u.id;

-- Members only
SELECT
    ROW_NUMBER() OVER (ORDER BY u.id) AS sno,
    u.username AS name,
    p.mobile_no AS mobile,
    u.email AS email,
    COALESCE(p.display_password, '') AS password,
    p.registered_at AS registered_date_time,
    sponsor_user.id AS sponsor_id,
    sponsor_user.username AS sponsor_name
FROM test_db.main_userprofile p
INNER JOIN test_db.auth_user u ON u.id = p.user_id
LEFT JOIN test_db.main_userprofile sponsor_profile ON sponsor_profile.id = p.referred_by_id
LEFT JOIN test_db.auth_user sponsor_user ON sponsor_user.id = sponsor_profile.user_id
WHERE p.role = 'member'
ORDER BY u.id;

-- Open users only
SELECT
    ROW_NUMBER() OVER (ORDER BY u.id) AS sno,
    u.username AS name,
    p.mobile_no AS mobile,
    u.email AS email,
    COALESCE(p.display_password, '') AS password,
    p.registered_at AS registered_date_time,
    sponsor_user.id AS sponsor_id,
    sponsor_user.username AS sponsor_name
FROM test_db.main_userprofile p
INNER JOIN test_db.auth_user u ON u.id = p.user_id
LEFT JOIN test_db.main_userprofile sponsor_profile ON sponsor_profile.id = p.referred_by_id
LEFT JOIN test_db.auth_user sponsor_user ON sponsor_user.id = sponsor_profile.user_id
WHERE p.role = 'open_user'
ORDER BY u.id;

-- =====================================================
-- OPTION 2: REFRESH AND STORE DIRECTLY IN WORKBENCH
-- This rebuilds test_db.user_id_reference in the exact
-- manager format you asked for.
-- =====================================================

DROP TABLE IF EXISTS test_db.user_id_reference;

CREATE TABLE test_db.user_id_reference (
    sno INT(11) NOT NULL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    generated_user_id VARCHAR(5),
    mobile VARCHAR(15),
    email VARCHAR(254),
    password VARCHAR(32),
    registered_date_time DATETIME(6),
    sponsor_id INT(11) NOT NULL DEFAULT 1,
    sponsor_name VARCHAR(150),
    CONSTRAINT fk_user_reference_sno FOREIGN KEY (sno) REFERENCES test_db.main_userprofile(id) ON DELETE CASCADE,
    CONSTRAINT fk_user_reference_sponsor FOREIGN KEY (sponsor_id) REFERENCES test_db.main_userprofile(id) ON DELETE RESTRICT
) ENGINE=InnoDB;

INSERT INTO test_db.user_id_reference (
    sno,
    name,
    generated_user_id,
    mobile,
    email,
    password,
    registered_date_time,
    sponsor_id,
    sponsor_name
)
SELECT
    p.id AS sno,
    u.username AS name,
    COALESCE(p.generated_user_id, '') AS generated_user_id,
    p.mobile_no AS mobile,
    u.email AS email,
    COALESCE(p.display_password, '') AS password,
    p.registered_at AS registered_date_time,
    COALESCE(p.referred_by_id, 1) AS sponsor_id,
    COALESCE(sponsor_user.username, 'DIRECT') AS sponsor_name
FROM test_db.main_userprofile p
INNER JOIN test_db.auth_user u ON u.id = p.user_id
LEFT JOIN test_db.main_userprofile sponsor_profile ON sponsor_profile.id = p.referred_by_id
LEFT JOIN test_db.auth_user sponsor_user ON sponsor_user.id = sponsor_profile.user_id
ORDER BY p.id;

-- Final manager query from stored table
SELECT
    sno,
    name,
    generated_user_id,
    mobile,
    email,
    password,
    registered_date_time,
    sponsor_id,
    sponsor_name
FROM test_db.user_id_reference
ORDER BY sno;

-- =====================================================
-- OPTIONAL: AFFILIATE TABLE (code, name, link)
-- =====================================================

DROP TABLE IF EXISTS test_db.affiliate_reference;

CREATE TABLE test_db.affiliate_reference (
    sno INT(11) NOT NULL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    affiliate_code VARCHAR(5),
    affiliate_link VARCHAR(255),
    sponsor_id INT(11) NOT NULL DEFAULT 1,
    sponsor_name VARCHAR(150),
    registered_date_time DATETIME(6),
    CONSTRAINT fk_affiliate_reference_sno FOREIGN KEY (sno) REFERENCES test_db.main_userprofile(id) ON DELETE CASCADE,
    CONSTRAINT fk_affiliate_reference_sponsor FOREIGN KEY (sponsor_id) REFERENCES test_db.main_userprofile(id) ON DELETE RESTRICT
) ENGINE=InnoDB;

INSERT INTO test_db.affiliate_reference (
    sno,
    name,
    affiliate_code,
    affiliate_link,
    sponsor_id,
    sponsor_name,
    registered_date_time
)
SELECT
    p.id AS sno,
    u.username AS name,
    COALESCE(p.generated_user_id, '') AS affiliate_code,
    CONCAT('http://127.0.0.1:8000/register/?referral=', COALESCE(NULLIF(p.generated_user_id, ''), CAST(u.id AS CHAR))) AS affiliate_link,
    COALESCE(p.referred_by_id, 1) AS sponsor_id,
    COALESCE(sponsor_user.username, 'DIRECT') AS sponsor_name,
    p.registered_at AS registered_date_time
FROM test_db.main_userprofile p
INNER JOIN test_db.auth_user u ON u.id = p.user_id
LEFT JOIN test_db.main_userprofile sponsor_profile ON sponsor_profile.id = p.referred_by_id
LEFT JOIN test_db.auth_user sponsor_user ON sponsor_user.id = sponsor_profile.user_id
ORDER BY p.id;

SELECT
    sno,
    name,
    affiliate_code,
    affiliate_link,
    sponsor_id,
    sponsor_name,
    registered_date_time
FROM test_db.affiliate_reference
ORDER BY sno;

-- =====================================================
-- OPTIONAL: REFRESH A SECOND TABLE FOR QUERY 2 FORMAT
-- Run this only if you want a stored copy of main_userprofile
-- in the manager display format as well.
-- =====================================================

DROP TABLE IF EXISTS test_db.main_userprofile_manager_format;

CREATE TABLE test_db.main_userprofile_manager_format (
    id BIGINT NOT NULL PRIMARY KEY,
    mobile_no VARCHAR(15),
    name VARCHAR(50),
    red_date_time DATETIME(6),
    users_id BIGINT
) ENGINE=InnoDB;

INSERT INTO test_db.main_userprofile_manager_format (
    id,
    mobile_no,
    name,
    red_date_time,
    users_id
)
SELECT
    id,
    mobile_no,
    role AS name,
    registered_at AS red_date_time,
    intro_id AS users_id
FROM test_db.main_userprofile
ORDER BY id;

SELECT
    id,
    mobile_no,
    name,
    red_date_time,
    users_id
FROM test_db.main_userprofile_manager_format
ORDER BY id;
