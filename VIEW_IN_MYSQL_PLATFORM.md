# View Tables in MySQL Platform - Step by Step

## Method 1: MySQL Workbench (RECOMMENDED - Best GUI)

### Step 1: Open MySQL Workbench
1. Press `Win` key and search for "MySQL Workbench"
2. Click to open it

### Step 2: Connect to Database
1. You'll see a box that says "MySQL Connections"
2. Click on "Local instance MySQL80" (or similar)
3. Enter password: `abhishek11`
4. Click OK

### Step 3: Select Database
1. On the left side, you'll see "Schemas" panel
2. Look for `placement_db` 
3. Right-click on `placement_db`
4. Click "Set as Default Schema" (or double-click on it)

### Step 4: View Tables
**Option A - Quick View of Data:**
1. Expand `placement_db` (click the arrow/triangle next to it)
2. Expand `Tables` folder
3. You'll see: `admins`, `students`, `jobs`, `applications`
4. **Right-click on any table** (e.g., `students`)
5. Select **"Select Rows - Limit 1000"**
6. The data appears in the main window!

**Option B - Write Custom Queries:**
1. Click the **SQL icon** (looks like a file) or press `Ctrl + T`
2. Type your query in the query window:
```sql
SELECT * FROM students;
```
3. Click the **lightning bolt** ⚡ icon (or press `Ctrl + Enter`)
4. Results appear below!

### Common Queries to Run in Workbench:

```sql
-- View all students (candidate accounts)
SELECT * FROM students;

-- View all admins (recruiter accounts)
SELECT * FROM admins;

-- View all jobs
SELECT * FROM jobs;

-- View all applications
SELECT * FROM applications;

-- View applications with full details (WITH JOINS)
SELECT 
    a.id AS app_id,
    s.name AS student_name,
    s.email AS student_email,
    j.job_title,
    j.company_name,
    a.status,
    a.applied_date,
    adm.name AS reviewed_by_admin,
    a.review_notes
FROM applications a
LEFT JOIN students s ON a.student_id = s.id
LEFT JOIN jobs j ON a.job_id = j.id
LEFT JOIN admins adm ON a.reviewed_by = adm.id
ORDER BY a.applied_date DESC;
```

---

## Method 2: MySQL Command Line Client

### Step 1: Open MySQL Command Line
1. Press `Win` key
2. Search for "MySQL 8.0 Command Line Client"
3. Click to open it
4. Enter password: `abhishek11`
5. Press Enter

### Step 2: Select Database
```sql
USE placement_db;
```
Press Enter

### Step 3: Run Queries
```sql
-- Show all tables
SHOW TABLES;

-- View students table
SELECT * FROM students;

-- View admins table
SELECT * FROM admins;

-- View applications table
SELECT * FROM applications;

-- View detailed applications with joins
SELECT 
    a.id,
    s.name AS student_name,
    j.job_title,
    j.company_name,
    a.status,
    a.applied_date,
    adm.name AS reviewed_by_admin,
    a.review_notes
FROM applications a
LEFT JOIN students s ON a.student_id = s.id
LEFT JOIN jobs j ON a.job_id = j.id
LEFT JOIN admins adm ON a.reviewed_by = adm.id;
```

### Tip: To see results better in Command Line
```sql
-- View with better formatting
SELECT * FROM students\G
```
The `\G` shows results vertically (easier to read)

---

## Method 3: phpMyAdmin (If Installed)

### Step 1: Open Browser
Go to: http://localhost/phpmyadmin

### Step 2: Login
- Username: `root`
- Password: `abhishek11`

### Step 3: Select Database
1. Click `placement_db` on the left side
2. You'll see all tables listed

### Step 4: View Table Data
1. Click on any table name (e.g., `students`)
2. Data appears automatically!
3. Can also click "SQL" tab and run custom queries

---

## Method 4: VS Code MySQL Extension (GUI in VS Code)

### Step 1: Install Extension
1. Open VS Code
2. Press `Ctrl + Shift + X` (Extensions panel)
3. Search for "MySQL" by **cweijan**
4. Click **Install**

### Step 2: Connect to MySQL
1. Click the **MySQL icon** in the left sidebar (looks like a database)
2. Click the **+** button (Add Connection)
3. Fill in the connection details:
   - **Name**: Local MySQL
   - **Host**: localhost
   - **Port**: 3306
   - **Username**: root
   - **Password**: abhishek11
4. Click **Connect**

### Step 3: View Tables
1. Expand the connection
2. Expand `placement_db`
3. Expand `Tables`
4. You'll see: `admins`, `applications`, `jobs`, `students`
5. **Right-click any table** → **"Show Table Data"**
6. Table opens in a new tab with all data!

### Step 4: Run Queries
1. Right-click on `placement_db`
2. Select **"New Query"**
3. Type your SQL:
```sql
SELECT * FROM students;
```
4. Press `Ctrl + Enter` or click **Run** button

---

## Method 5: HeidiSQL (Free Alternative to Workbench)

If you don't have MySQL Workbench:

### Download & Install
1. Go to: https://www.heidisql.com/download.php
2. Download and install

### Connect
1. Open HeidiSQL
2. Click "New" at bottom left
3. Settings:
   - Network type: MySQL (TCP/IP)
   - Hostname: localhost
   - User: root
   - Password: abhishek11
   - Port: 3306
4. Click "Open"

### View Data
1. Expand `placement_db` on left
2. Click on any table
3. Click "Data" tab to see all rows

---

## Quick Reference - All Login Accounts

### Students (Candidates)
| Email | Password |
|-------|----------|
| anushka@example.com | anushka123 |
| rahul@example.com | rahul123 |
| priya@example.com | priya123 |
| amit@example.com | amit123 |

### Admins/Recruiters
| Email | Password | Role |
|-------|----------|------|
| admin@placement.com | admin123 | ADMIN |
| recruiter@technova.com | recruiter123 | RECRUITER |
| recruiter@pixelcraft.com | recruiter123 | RECRUITER |

---

## Tables in Database

Your `placement_db` has these tables:
1. **students** - Student/candidate accounts
2. **admins** - Admin/recruiter accounts
3. **jobs** - Job postings
4. **applications** - Applications with review status

---

## Troubleshooting

### Can't Find MySQL Workbench?
- Check if it's installed: Search in Start menu
- If not installed, download from: https://dev.mysql.com/downloads/workbench/

### Can't Connect - Access Denied?
- Make sure password is exactly: `abhishek11`
- Check if MySQL service is running:
  ```powershell
  Get-Service -Name MySQL80
  ```

### Want to See Structure of Tables?
```sql
-- Show table structure
DESCRIBE students;
DESCRIBE admins;
DESCRIBE jobs;
DESCRIBE applications;
```

---

## BEST OPTION FOR YOU

**I recommend MySQL Workbench** because:
✅ Visual interface
✅ Easy to use
✅ Can see multiple tables at once
✅ Can export data
✅ Most popular MySQL GUI tool

Just follow the "Method 1" steps above!
