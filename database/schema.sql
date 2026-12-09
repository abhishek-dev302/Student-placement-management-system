-- ============================================
-- Student Placement Management System - Schema
-- ============================================

CREATE DATABASE IF NOT EXISTS placement_db;
USE placement_db;

DROP TABLE IF EXISTS applications;
DROP TABLE IF EXISTS jobs;
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS admins;

-- ----------------------------
-- ADMINS/RECRUITERS
-- ----------------------------
CREATE TABLE admins (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    company_name VARCHAR(150),
    phone VARCHAR(20),
    role VARCHAR(50) DEFAULT 'RECRUITER',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ----------------------------
-- STUDENTS
-- ----------------------------
CREATE TABLE students (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    phone VARCHAR(20),
    college VARCHAR(150),
    degree VARCHAR(100),
    graduation_year VARCHAR(10),
    skills VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ----------------------------
-- JOBS
-- ----------------------------
CREATE TABLE jobs (
    id INT AUTO_INCREMENT PRIMARY KEY,
    company_name VARCHAR(150) NOT NULL,
    job_title VARCHAR(150) NOT NULL,
    location VARCHAR(100),
    job_type VARCHAR(50),
    experience VARCHAR(50),
    salary_range VARCHAR(50),
    skills VARCHAR(255),
    description TEXT,
    posted_date DATE,
    posted_by INT,
    status VARCHAR(30) DEFAULT 'ACTIVE',
    CONSTRAINT fk_jobs_admin FOREIGN KEY (posted_by) REFERENCES admins(id) ON DELETE SET NULL
);

-- ----------------------------
-- APPLICATIONS
-- References both students and jobs.
-- ----------------------------
CREATE TABLE applications (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT,
    job_id INT NOT NULL,
    applicant_name VARCHAR(100),
    applicant_email VARCHAR(100),
    applicant_phone VARCHAR(20),
    applicant_skills VARCHAR(255),
    resume_link VARCHAR(255),
    cover_letter TEXT,
    status VARCHAR(30) DEFAULT 'Applied',
    applied_date DATE,
    reviewed_by INT,
    review_notes TEXT,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_applications_student FOREIGN KEY (student_id) REFERENCES students(id) ON DELETE SET NULL,
    CONSTRAINT fk_applications_job FOREIGN KEY (job_id) REFERENCES jobs(id) ON DELETE CASCADE,
    CONSTRAINT fk_applications_reviewer FOREIGN KEY (reviewed_by) REFERENCES admins(id) ON DELETE SET NULL
);


-- ============================================
-- USEFUL QUERIES
-- ============================================

-- SELECT: applications belonging to one logged-in student
-- SELECT a.id, s.name, s.email, j.company_name, j.job_title, a.status, a.applied_date
-- FROM applications a
-- JOIN students s ON a.student_id = s.id
-- JOIN jobs j ON a.job_id = j.id
-- WHERE a.student_id = 1;

-- SELECT: all applications with full details (for recruiters)
-- SELECT 
--     a.id AS application_id,
--     s.name AS student_name,
--     s.email AS student_email,
--     s.phone AS student_phone,
--     s.college,
--     s.degree,
--     s.graduation_year,
--     j.company_name,
--     j.job_title,
--     j.location,
--     a.applicant_skills,
--     a.resume_link,
--     a.cover_letter,
--     a.status,
--     a.applied_date,
--     a.review_notes,
--     adm.name AS reviewed_by_name
-- FROM applications a
-- LEFT JOIN students s ON a.student_id = s.id
-- JOIN jobs j ON a.job_id = j.id
-- LEFT JOIN admins adm ON a.reviewed_by = adm.id
-- ORDER BY a.applied_date DESC;

-- SELECT: job statistics for recruiter dashboard
-- SELECT 
--     j.id,
--     j.job_title,
--     j.company_name,
--     COUNT(a.id) AS total_applications,
--     SUM(CASE WHEN a.status = 'Applied' THEN 1 ELSE 0 END) AS new_applications,
--     SUM(CASE WHEN a.status = 'Shortlisted' THEN 1 ELSE 0 END) AS shortlisted,
--     SUM(CASE WHEN a.status = 'Selected' THEN 1 ELSE 0 END) AS selected
-- FROM jobs j
-- LEFT JOIN applications a ON j.id = a.job_id
-- GROUP BY j.id, j.job_title, j.company_name
-- ORDER BY total_applications DESC;

-- UPDATE: mark an application as Selected with reviewer
-- UPDATE applications 
-- SET status = 'Selected', reviewed_by = 1, review_notes = 'Excellent candidate'
-- WHERE id = 1;

-- DELETE: withdraw an application
-- DELETE FROM applications WHERE id = 1;

-- SELECT: top colleges by placements
-- SELECT 
--     s.college,
--     COUNT(DISTINCT s.id) AS total_students,
--     COUNT(a.id) AS total_applications,
--     SUM(CASE WHEN a.status = 'Selected' THEN 1 ELSE 0 END) AS placements
-- FROM students s
-- LEFT JOIN applications a ON s.id = a.student_id
-- GROUP BY s.college
-- ORDER BY placements DESC;
