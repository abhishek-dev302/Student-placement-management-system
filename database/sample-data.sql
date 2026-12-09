-- ============================================
-- Sample Data for Student Placement Management System
-- Run this AFTER schema.sql
-- ============================================

USE placement_db;

-- ----------------------------
-- ADMINS/RECRUITERS
-- ----------------------------
INSERT INTO admins (name, email, password, company_name, phone, role) VALUES
('John Williams', 'admin@placement.com', 'admin123', 'Placement Cell', '9876543200', 'ADMIN'),
('Sarah Johnson', 'recruiter@technova.com', 'recruiter123', 'TechNova Solutions', '9876543201', 'RECRUITER'),
('Michael Chen', 'recruiter@pixelcraft.com', 'recruiter123', 'PixelCraft Studios', '9876543202', 'RECRUITER');

-- ----------------------------
-- STUDENTS
-- ----------------------------
INSERT INTO students (name, email, password, phone, college, degree, graduation_year, skills) VALUES
('Anushka Singh', 'anushka@example.com', 'anushka123', '9876543210', 'Guru Nanak Institute of Technology', 'B.Tech Computer Science', '2027', 'Java, Spring Boot, SQL, JavaScript, Salesforce'),
('Rahul Sharma', 'rahul@example.com', 'rahul123', '9876543211', 'Delhi Technological University', 'B.Tech Information Technology', '2026', 'Python, Django, React, PostgreSQL'),
('Priya Patel', 'priya@example.com', 'priya123', '9876543212', 'VIT Vellore', 'B.Tech Computer Science', '2027', 'Java, Spring Boot, Angular, MySQL'),
('Amit Kumar', 'amit@example.com', 'amit123', '9876543213', 'NIT Trichy', 'B.Tech Computer Science', '2026', 'C++, Python, Machine Learning, TensorFlow');

-- ----------------------------
-- JOBS
-- ----------------------------
INSERT INTO jobs (company_name, job_title, location, job_type, experience, salary_range, skills, description, posted_date, posted_by, status) VALUES
('TechNova Solutions', 'Java Developer', 'Bangalore', 'Full Time', '0-1 years', '4-6 LPA', 'Java, Spring Boot, SQL',
 'Work on backend microservices for enterprise clients. Strong fundamentals in Java and REST APIs required.', '2026-09-01', 2, 'ACTIVE'),

('PixelCraft Studios', 'Frontend Developer', 'Pune', 'Full Time', '0-2 years', '3.5-5.5 LPA', 'HTML, CSS, JavaScript, React',
 'Build responsive, pixel-perfect UIs for consumer-facing web apps.', '2026-09-03', 3, 'ACTIVE'),

('DataSense Analytics', 'Data Analyst', 'Hyderabad', 'Full Time', '0-1 years', '3-5 LPA', 'SQL, Excel, Python, Power BI',
 'Analyze business data and build dashboards to support decision-making.', '2026-09-05', 1, 'ACTIVE'),

('CloudForce Systems', 'Salesforce Developer', 'Remote', 'Full Time', '0-1 years', '5-7 LPA', 'Salesforce, Apex, LWC, SOQL',
 'Develop and customize Salesforce applications for CRM clients.', '2026-09-06', 1, 'ACTIVE'),

('Nimbus Tech', 'Full Stack Developer', 'Bangalore', 'Full Time', '1-2 years', '6-9 LPA', 'Java, Spring Boot, React, MySQL',
 'End-to-end feature development across frontend and backend.', '2026-09-08', 2, 'ACTIVE'),

('BrightPath Software', 'Software Engineer Intern', 'Kolkata', 'Internship', '0 years', '15-20k per month', 'Java, DSA, Git',
 'Internship opportunity for final-year students to work on real production code.', '2026-09-10', 1, 'ACTIVE'),

('Orbit Systems', 'Software Developer', 'Chennai', 'Full Time', '0-1 years', '4-6 LPA', 'Java, SQL, Spring Boot',
 'Join our core engineering team building scalable backend services.', '2026-09-11', 2, 'ACTIVE'),

('Vertex Innovations', 'Java Developer', 'Noida', 'Full Time', '1-3 years', '7-10 LPA', 'Java, Hibernate, MySQL, REST APIs',
 'Maintain and enhance backend systems for a fintech product.', '2026-09-12', 1, 'ACTIVE'),

('QuantumEdge Technologies', 'Frontend Developer', 'Mumbai', 'Full Time', '0-2 years', '4-6 LPA', 'JavaScript, HTML, CSS, Vue',
 'Craft engaging, high-performance interfaces for a SaaS dashboard.', '2026-09-13', 3, 'ACTIVE'),

('Sterling Analytics', 'Data Analyst', 'Remote', 'Internship', '0 years', '12-18k per month', 'SQL, Python, Excel',
 'Support the analytics team with data cleaning and reporting.', '2026-09-14', 1, 'ACTIVE'),

('Helix Cloud Labs', 'Full Stack Developer', 'Gurgaon', 'Full Time', '0-1 years', '5-7 LPA', 'JavaScript, Java, MySQL, Spring Boot',
 'Build features across the stack for a fast-growing cloud platform.', '2026-09-15', 2, 'ACTIVE'),

('Marvel Softwares', 'Software Developer', 'Bangalore', 'Internship', '0 years', '20-25k per month', 'Java, SQL, Problem Solving',
 'Great starting point for students strong in DSA and core Java.', '2026-09-16', 2, 'ACTIVE');

-- ----------------------------
-- APPLICATIONS
-- (linking student_id = 1 to a few jobs above)
-- ----------------------------
INSERT INTO applications (student_id, job_id, applicant_name, applicant_email, applicant_phone, applicant_skills, resume_link, cover_letter, status, applied_date, reviewed_by, review_notes) VALUES
(1, 1, 'Anushka Singh', 'anushka@example.com', '9876543210', 'Java, Spring Boot, SQL', 'https://drive.google.com/resume-anushka', 'I am excited to apply for the Java Developer role at TechNova.', 'Under Review', '2026-09-15', 2, 'Strong Java skills, scheduled for interview'),
(1, 4, 'Anushka Singh', 'anushka@example.com', '9876543210', 'Salesforce, Apex, LWC', 'https://drive.google.com/resume-anushka', 'My Salesforce project experience aligns well with this role.', 'Shortlisted', '2026-09-16', 1, 'Excellent Salesforce projects'),
(1, 7, 'Anushka Singh', 'anushka@example.com', '9876543210', 'Java, SQL, Spring Boot', 'https://drive.google.com/resume-anushka', 'Applying for the Software Developer role at Orbit Systems.', 'Applied', '2026-09-18', NULL, NULL),
(1, 11, 'Anushka Singh', 'anushka@example.com', '9876543210', 'JavaScript, Java, MySQL', 'https://drive.google.com/resume-anushka', 'Interested in the Full Stack Developer opportunity.', 'Applied', '2026-09-19', NULL, NULL),
(1, 6, 'Anushka Singh', 'anushka@example.com', '9876543210', 'Java, DSA, Git', 'https://drive.google.com/resume-anushka', 'Would love the internship opportunity at BrightPath.', 'Selected', '2026-09-10', 1, 'Top performer, offered position'),
(2, 1, 'Rahul Sharma', 'rahul@example.com', '9876543211', 'Python, Django, React', 'https://drive.google.com/resume-rahul', 'Interested in learning Java development.', 'Applied', '2026-09-20', NULL, NULL),
(2, 2, 'Rahul Sharma', 'rahul@example.com', '9876543211', 'React, JavaScript, HTML, CSS', 'https://drive.google.com/resume-rahul', 'Strong frontend skills with React experience.', 'Under Review', '2026-09-21', 3, 'Good React portfolio'),
(3, 1, 'Priya Patel', 'priya@example.com', '9876543212', 'Java, Spring Boot, MySQL', 'https://drive.google.com/resume-priya', 'Passionate about backend development.', 'Shortlisted', '2026-09-17', 2, 'Strong technical background'),
(3, 5, 'Priya Patel', 'priya@example.com', '9876543212', 'Java, Spring Boot, Angular, MySQL', 'https://drive.google.com/resume-priya', 'Full stack developer with 2 years experience.', 'Under Review', '2026-09-18', 2, 'Reviewing experience level'),
(4, 3, 'Amit Kumar', 'amit@example.com', '9876543213', 'Python, Machine Learning, SQL', 'https://drive.google.com/resume-amit', 'Data analysis enthusiast with ML background.', 'Applied', '2026-09-22', NULL, NULL);
