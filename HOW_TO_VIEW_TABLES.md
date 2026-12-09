# How to View SQL Tables Manually - Step by Step Guide

## Method 1: Using VS Code Terminal (RECOMMENDED)

### Step 1: Open VS Code Terminal
1. Open VS Code
2. Press `Ctrl + ~` (or go to Terminal → New Terminal)
3. Make sure you're in the project directory:
   ```
   C:\Users\abhis\Downloads\student-placement-management-system-main\student-placement-management-system-main
   ```

### Step 2: Navigate to Project Root (if needed)
```powershell
cd C:\Users\abhis\Downloads\student-placement-management-system-main\student-placement-management-system-main
```

### Step 3: Run the SQL Query File
```powershell
Get-Content "database\view-all-data.sql" | & "C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe" -u root -pabhishek11
```

This will display all tables and data!

---

## Method 2: Using PowerShell (Outside VS Code)

### Step 1: Open PowerShell
- Press `Win + X` and select "Windows PowerShell"
- Or search for "PowerShell" in Start menu

### Step 2: Navigate to Project Directory
```powershell
cd C:\Users\abhis\Downloads\student-placement-management-system-main\student-placement-management-system-main
```

### Step 3: Run the Command
```powershell
Get-Content "database\view-all-data.sql" | & "C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe" -u root -pabhishek11
```

---

## Method 3: Using MySQL Command Line Client

### Step 1: Open MySQL Command Line
1. Search for "MySQL Command Line Client" in Start menu
2. Click to open it
3. Enter password: `abhishek11`

### Step 2: Run These Commands One by One
```sql
USE placement_db;

-- View Students Table
SELECT * FROM students;

-- View Admins Table
SELECT * FROM admins;

-- View Applications with Review Status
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

-- View Jobs Table
SELECT * FROM jobs;
```

---

## Method 4: Using MySQL Workbench (GUI Tool)

### Step 1: Open MySQL Workbench
1. Search for "MySQL Workbench" in Start menu
2. Click on your local connection

### Step 2: Connect to Database
1. Click on your connection (usually "Local instance MySQL80")
2. Enter password: `abhishek11`

### Step 3: Select Database
1. Click on "Schemas" tab (left side)
2. Find and expand `placement_db`
3. Right-click on `placement_db` → "Set as Default Schema"

### Step 4: View Tables
**Option A - Quick View:**
1. Expand `placement_db` → `Tables`
2. Right-click on any table (e.g., `students`)
3. Select "Select Rows - Limit 1000"

**Option B - Custom Query:**
1. Click "Query" button or press `Ctrl + T`
2. Type your SQL query:
```sql
SELECT * FROM students;
```
3. Click the lightning bolt ⚡ icon to execute

---

## Method 5: Using VS Code MySQL Extension

### Step 1: Install MySQL Extension
1. Open VS Code
2. Press `Ctrl + Shift + X` (Extensions)
3. Search for "MySQL" by cweijan
4. Click Install

### Step 2: Connect to Database
1. Click the MySQL icon in left sidebar
2. Click "+" to add connection
3. Enter details:
   - Host: `localhost`
   - Port: `3306`
   - Username: `root`
   - Password: `abhishek11`
4. Click "Connect"

### Step 3: View Tables
1. Expand the connection
2. Expand `placement_db`
3. Expand `Tables`
4. Right-click any table → "Show Table Data"

---

## Quick Commands Reference (For Terminal/PowerShell)

### View All Tables in Database
```powershell
& "C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe" -u root -pabhishek11 placement_db -e "SHOW TABLES;"
```

### View Students Table
```powershell
& "C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe" -u root -pabhishek11 placement_db -e "SELECT * FROM students;"
```

### View Admins Table
```powershell
& "C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe" -u root -pabhishek11 placement_db -e "SELECT * FROM admins;"
```

### View Applications Table
```powershell
& "C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe" -u root -pabhishek11 placement_db -e "SELECT * FROM applications;"
```

### View Jobs Table
```powershell
& "C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe" -u root -pabhishek11 placement_db -e "SELECT * FROM jobs;"
```

### View Applications with JOIN (Detailed View)
```powershell
& "C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe" -u root -pabhishek11 placement_db -e "SELECT a.id, s.name AS student_name, j.job_title, j.company_name, a.status, a.applied_date, adm.name AS reviewed_by_admin, a.review_notes FROM applications a LEFT JOIN students s ON a.student_id = s.id LEFT JOIN jobs j ON a.job_id = j.id LEFT JOIN admins adm ON a.reviewed_by = adm.id;"
```

---

## Troubleshooting

### Issue: "Cannot find path"
**Solution:** Make sure you're in the correct directory
```powershell
cd C:\Users\abhis\Downloads\student-placement-management-system-main\student-placement-management-system-main
```

### Issue: "mysql.exe not found"
**Solution:** Check if MySQL is installed
```powershell
Test-Path "C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe"
```

### Issue: "Access Denied"
**Solution:** Verify your password is correct (`abhishek11`)

---

## Export Tables to CSV (Bonus)

### Export Students Table to CSV
```powershell
& "C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe" -u root -pabhishek11 placement_db -e "SELECT * FROM students;" | Out-File -FilePath "students.csv"
```

### Export Admins Table to CSV
```powershell
& "C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe" -u root -pabhishek11 placement_db -e "SELECT * FROM admins;" | Out-File -FilePath "admins.csv"
```

### Export Applications Table to CSV
```powershell
& "C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe" -u root -pabhishek11 placement_db -e "SELECT * FROM applications;" | Out-File -FilePath "applications.csv"
```

---

## Summary - Easiest Methods

**For Quick View in VS Code:**
1. Open Terminal in VS Code (`Ctrl + ~`)
2. Make sure you're in project root
3. Run: 
```powershell
& "C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe" -u root -pabhishek11 placement_db -e "SELECT * FROM students;"
```

**For GUI View:**
1. Open MySQL Workbench
2. Connect with password: `abhishek11`
3. Select `placement_db` schema
4. Right-click tables → "Select Rows"

**All tables available:**
- `students` - Student login accounts
- `admins` - Admin/Recruiter login accounts  
- `jobs` - Job postings
- `applications` - Applications with admin review status
