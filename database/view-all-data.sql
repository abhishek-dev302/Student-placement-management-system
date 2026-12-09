-- =====================================================
-- VIEW ALL DATABASE TABLES AND THEIR DATA
-- Student Placement Management System
-- =====================================================

USE placement_db;

-- =====================================================
-- 1. STUDENTS TABLE (Candidate Login Credentials)
-- =====================================================
SELECT 'STUDENTS TABLE - CANDIDATE ACCOUNTS' AS Info;
DESCRIBE students;

SELECT * FROM students;

-- =====================================================
-- 2. ADMINS TABLE (Admin/Recruiter Login Credentials)
-- =====================================================
SELECT 'ADMINS TABLE - RECRUITER/ADMIN ACCOUNTS' AS Info;
DESCRIBE admins;

SELECT * FROM admins;

-- =====================================================
-- 3. JOBS TABLE
-- =====================================================
SELECT 'JOBS TABLE' AS Info;
DESCRIBE jobs;

SELECT id, company_name, job_title, location, job_type, salary_range, posted_date, status 
FROM jobs;

-- =====================================================
-- 4. APPLICATIONS TABLE (With Admin Review Status)
-- =====================================================
SELECT 'APPLICATIONS TABLE - WITH REVIEW STATUS' AS Info;
DESCRIBE applications;

-- Simple view
SELECT id, student_id, job_id, applicant_name, status, applied_date, reviewed_by, review_notes 
FROM applications;

-- =====================================================
-- 5. DETAILED APPLICATION VIEW WITH JOINS
-- Shows Student Name, Job Details, and Reviewer Name
-- =====================================================
SELECT 'DETAILED APPLICATIONS WITH NAMES' AS Info;

SELECT 
    a.id AS app_id,
    s.name AS student_name,
    s.email AS student_email,
    j.job_title,
    j.company_name,
    a.status,
    a.applied_date,
    adm.name AS reviewed_by_admin,
    adm.role AS reviewer_role,
    a.review_notes,
    a.updated_at
FROM applications a
LEFT JOIN students s ON a.student_id = s.id
LEFT JOIN jobs j ON a.job_id = j.id
LEFT JOIN admins adm ON a.reviewed_by = adm.id
ORDER BY a.applied_date DESC;

-- =====================================================
-- 6. LOGIN CREDENTIALS SUMMARY
-- =====================================================
SELECT 'ALL LOGIN ACCOUNTS' AS Info;

SELECT 'STUDENT' AS user_type, name, email, password, NULL AS role, NULL AS company_name 
FROM students
UNION
SELECT 'ADMIN' AS user_type, name, email, password, role, company_name 
FROM admins
ORDER BY user_type, name;

-- =====================================================
-- 7. APPLICATION STATUS SUMMARY
-- =====================================================
SELECT 'APPLICATION STATUS SUMMARY' AS Info;

SELECT 
    status,
    COUNT(*) AS count,
    GROUP_CONCAT(DISTINCT applicant_name SEPARATOR ', ') AS applicants
FROM applications
GROUP BY status;

-- =====================================================
-- 8. ADMIN REVIEW ACTIVITY
-- Shows which admins have reviewed which applications
-- =====================================================
SELECT 'ADMIN REVIEW ACTIVITY' AS Info;

SELECT 
    adm.name AS admin_name,
    adm.role,
    COUNT(a.id) AS applications_reviewed,
    GROUP_CONCAT(DISTINCT a.status SEPARATOR ', ') AS statuses_given
FROM admins adm
LEFT JOIN applications a ON adm.id = a.reviewed_by
GROUP BY adm.id, adm.name, adm.role;

-- =====================================================
-- 9. STUDENT APPLICATION SUMMARY
-- Shows how many applications each student has submitted
-- =====================================================
SELECT 'STUDENT APPLICATION SUMMARY' AS Info;

SELECT 
    s.name AS student_name,
    s.email,
    s.college,
    COUNT(a.id) AS total_applications,
    SUM(CASE WHEN a.status = 'Selected' THEN 1 ELSE 0 END) AS selected,
    SUM(CASE WHEN a.status = 'Shortlisted' THEN 1 ELSE 0 END) AS shortlisted,
    SUM(CASE WHEN a.status = 'Rejected' THEN 1 ELSE 0 END) AS rejected
FROM students s
LEFT JOIN applications a ON s.id = a.student_id
GROUP BY s.id, s.name, s.email, s.college;
