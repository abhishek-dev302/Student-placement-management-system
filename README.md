# Student Placement & Career Management System

A comprehensive full-stack placement portal with role-based access for **students**, **recruiters**, and **placement administrators**.

## Features

### Student Features
- **Authentication**: Secure registration and login
- **Profile Management**: Edit and maintain profile information
- **Job Discovery**: Browse, search, and filter jobs by type, location, and skills
- **Application Management**: Apply to jobs and track application status
- **Dashboard Analytics**: View application statistics and placement progress

### Recruiter/Admin Features
- **Separate Admin Portal**: Dedicated interface at `/admin.html`
- **Application Management**: View, review, and update all student applications
- **Status Tracking**: Change application status (Applied, Under Review, Shortlisted, Rejected, Selected)
- **Review System**: Add review notes for each application
- **Job Posting**: Create and manage job postings
- **Student Database**: View all registered students and their details
- **Analytics Dashboard**: 
  - Application statistics by status
  - College-wise placement analytics
  - Success rate calculations
  - Job-wise application counts

### Database Features
- **Relational Design**: Well-normalized schema with foreign keys
- **Four Main Tables**:
  - `admins` - Recruiter and admin accounts
  - `students` - Student profiles and credentials
  - `jobs` - Job postings with recruiter tracking
  - `applications` - Applications with review tracking
- **Advanced Queries**: Joins, aggregations, and analytics queries included
- **Referential Integrity**: Foreign key constraints and cascading deletes

## Technology Stack

### Backend
- **Java 17**
- **Spring Boot 3.3.4**
- **Spring Data JPA**
- **MySQL 8.0**
- **Maven**
- **RESTful API Design**

### Frontend
- **HTML5**
- **CSS3**
- **Vanilla JavaScript**
- **Responsive Design**
- **Dual Portal System** (Student + Admin)

### Database
- **MySQL 8.0**
- **Enhanced Schema** with admin/recruiter support
- **Sample Data** with 3 admins, 4 students, 12 jobs, 10 applications

## Project Structure

```
student-placement-management-system/
├── backend/
│   ├── src/
│   │   └── main/
│   │       ├── java/com/placement/
│   │       │   ├── PlacementApplication.java
│   │       │   ├── config/
│   │       │   │   └── CorsConfig.java
│   │       │   ├── controller/
│   │       │   │   ├── AuthController.java (Student + Admin login)
│   │       │   │   ├── AdminController.java (NEW)
│   │       │   │   ├── StudentController.java
│   │       │   │   ├── JobController.java
│   │       │   │   └── ApplicationController.java
│   │       │   ├── model/
│   │       │   │   ├── Admin.java (NEW)
│   │       │   │   ├── Student.java
│   │       │   │   ├── Job.java (Enhanced)
│   │       │   │   └── Application.java (Enhanced)
│   │       │   └── repository/
│   │       │       ├── AdminRepository.java (NEW)
│   │       │       ├── StudentRepository.java
│   │       │       ├── JobRepository.java
│   │       │       └── ApplicationRepository.java
│   │       └── resources/
│   │           └── application.properties
│   └── pom.xml
├── frontend/
│   ├── index.html (Student Portal)
│   ├── admin.html (Admin Portal - NEW)
│   ├── script.js (Student functionality)
│   ├── admin-script.js (Admin functionality - NEW)
│   └── style.css
├── database/
│   ├── schema.sql (Enhanced with admin tables)
│   └── sample-data.sql (Enhanced with admin data)
└── README.md
```

## Enhanced Database Schema

### Tables

#### 1. admins
```sql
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
```

#### 2. students
```sql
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
```

#### 3. jobs
```sql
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
    FOREIGN KEY (posted_by) REFERENCES admins(id)
);
```

#### 4. applications
```sql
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
    FOREIGN KEY (student_id) REFERENCES students(id) ON DELETE SET NULL,
    FOREIGN KEY (job_id) REFERENCES jobs(id) ON DELETE CASCADE,
    FOREIGN KEY (reviewed_by) REFERENCES admins(id) ON DELETE SET NULL
);
```

## Setup Instructions

### Prerequisites
- Java 17 or higher
- Maven 3.6+
- MySQL 8.0+
- Python 3.x (for frontend server)

### Database Setup

1. Ensure MySQL is running
2. Database credentials configured:
   - Username: `root`
   - Password: `abhishek11`
   - Database: `placement_db`

3. Tables and data are automatically loaded via the updated schema

### Backend Setup

1. Navigate to the backend directory:
   ```bash
   cd backend
   ```

2. Build the project:
   ```bash
   mvn clean install -DskipTests
   ```

3. Run the application:
   ```bash
   java -jar target/student-placement-system-1.0.0.jar
   ```

Backend server runs on `http://localhost:8080`

### Frontend Setup

1. Navigate to the frontend directory:
   ```bash
   cd frontend
   ```

2. Start HTTP server:
   ```bash
   python -m http.server 3000
   ```

Frontend available at `http://localhost:3000`

## Access URLs

### Student Portal
- **URL**: http://localhost:3000/index.html
- **Demo Account**: 
  - Email: anushka@example.com
  - Password: anushka123

### Admin/Recruiter Portal
- **URL**: http://localhost:3000/admin.html
- **Demo Accounts**:
  - **Admin**: admin@placement.com / admin123
  - **Recruiter (TechNova)**: recruiter@technova.com / recruiter123
  - **Recruiter (PixelCraft)**: recruiter@pixelcraft.com / recruiter123

## API Endpoints

### Authentication
- `POST /api/auth/register` - Register new student
- `POST /api/auth/login` - Student login
- `POST /api/auth/admin/login` - Admin/Recruiter login
- `POST /api/auth/admin/register` - Register new admin

### Students
- `GET /api/students` - Get all students (admin)
- `GET /api/students/{id}` - Get student profile
- `PUT /api/students/{id}` - Update student profile

### Admins
- `GET /api/admins` - Get all admins
- `GET /api/admins/{id}` - Get admin by ID
- `PUT /api/admins/{id}` - Update admin profile

### Jobs
- `GET /api/jobs` - Get all jobs
- `GET /api/jobs/{id}` - Get job by ID
- `POST /api/jobs` - Create new job posting

### Applications
- `GET /api/applications` - Get all applications (with optional studentId filter)
- `POST /api/applications` - Submit new application
- `PUT /api/applications/{id}` - Update application status/review
- `DELETE /api/applications/{id}` - Withdraw application

## Key SQL Features Demonstrated

### Complex Joins
```sql
SELECT a.id, s.name AS student_name, j.company_name, j.job_title,
       a.status, a.review_notes, adm.name AS reviewed_by_name
FROM applications a
LEFT JOIN students s ON a.student_id = s.id
JOIN jobs j ON a.job_id = j.id
LEFT JOIN admins adm ON a.reviewed_by = adm.id;
```

### Aggregations
```sql
SELECT j.job_title, j.company_name,
       COUNT(a.id) AS total_applications,
       SUM(CASE WHEN a.status = 'Shortlisted' THEN 1 ELSE 0 END) AS shortlisted
FROM jobs j
LEFT JOIN applications a ON j.id = a.job_id
GROUP BY j.id;
```

### Analytics Query
```sql
SELECT s.college, COUNT(DISTINCT s.id) AS total_students,
       SUM(CASE WHEN a.status = 'Selected' THEN 1 ELSE 0 END) AS placements
FROM students s
LEFT JOIN applications a ON s.id = a.student_id
GROUP BY s.college;
```

## Admin Dashboard Features

1. **Overview Dashboard**
   - Total applications count
   - Pending review count
   - Shortlisted applications
   - Selected candidates
   - Active jobs
   - Registered students

2. **Application Management**
   - View all applications with filters
   - Change application status
   - Add review notes
   - Track reviewer information
   - View student resumes

3. **Job Management**
   - View all posted jobs
   - See application counts per job
   - Track job status (Active/Closed)
   - Post new jobs with salary information

4. **Student Database**
   - View all registered students
   - See student details and skills
   - Track application counts per student

5. **Analytics**
   - Visual charts for application status distribution
   - College-wise placement statistics
   - Success rate calculations
   - Placement trends

## Sample Data

### Admins
- 3 admin/recruiter accounts with different roles

### Students
- 4 student accounts from different colleges

### Jobs
- 12 job postings from various companies
- Mix of Full Time and Internship positions
- Salary ranges included

### Applications
- 10 sample applications in various statuses
- Some with review notes from recruiters

## Testing

### Student Portal Testing
1. Login at http://localhost:3000/index.html
2. Browse jobs with filters
3. Apply to jobs
4. Track application status
5. Edit profile

### Admin Portal Testing
1. Login at http://localhost:3000/admin.html
2. View dashboard statistics
3. Review and update applications
4. Post new jobs
5. View analytics

## Future Enhancements

- JWT-based authentication
- Email notifications for status updates
- File upload for resume management
- Advanced search with Elasticsearch
- Interview scheduling system
- Bulk operations for recruiters
- Export reports to PDF/Excel
- Mobile app integration

## License

Educational project demonstrating full-stack development with Spring Boot, MySQL, and modern web technologies.

## Author

Developed as a comprehensive placement management system showcasing:
- RESTful API design
- Relational database design with foreign keys
- Role-based access control
- Dual portal architecture
- Real-world CRUD operations
- Analytics and reporting
