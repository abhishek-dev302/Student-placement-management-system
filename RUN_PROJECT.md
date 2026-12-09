# 🚀 How to Run Your Student Placement Management System

## Quick Start - 3 Steps

### Prerequisites Check
- ✅ MySQL should be running
- ✅ Password: abhishek11
- ✅ Database: placement_db

---

## Step 1: Start MySQL (if not running)

```powershell
Start-Service -Name MySQL80
```

Verify it's running:
```powershell
Get-Service -Name MySQL80
```

---

## Step 2: Start Backend (Spring Boot)

### Open Terminal 1 in VS Code

Navigate to backend folder:
```powershell
cd C:\Users\abhis\Downloads\student-placement-management-system-main\student-placement-management-system-main\backend
```

Run the backend:
```powershell
java -jar target\student-placement-system-1.0.0.jar
```

**Wait for this message:**
```
Started PlacementApplication in X seconds
```

✅ Backend is now running on: **http://localhost:8080**

**Keep this terminal open!**

---

## Step 3: Start Frontend (HTTP Server)

### Open Terminal 2 in VS Code (Click + button in terminal)

Navigate to frontend folder:
```powershell
cd C:\Users\abhis\Downloads\student-placement-management-system-main\student-placement-management-system-main\frontend
```

Start the frontend server:
```powershell
python -m http.server 3000
```

**You'll see:**
```
Serving HTTP on :: port 3000 (http://[::]:3000/)
```

✅ Frontend is now running on: **http://localhost:3000**

**Keep this terminal open too!**

---

## Step 4: Access Your Application

### Open your web browser and go to:

#### **Student Portal:**
```
http://localhost:3000/index.html
```

**Demo Student Login:**
- Email: `anushka@example.com`
- Password: `anushka123`

**Other Students:**
- rahul@example.com / rahul123
- priya@example.com / priya123
- amit@example.com / amit123

---

#### **Admin/Recruiter Portal:**
```
http://localhost:3000/admin.html
```

**Admin Login:**
- Email: `admin@placement.com`
- Password: `admin123`

**Recruiter Logins:**
- recruiter@technova.com / recruiter123
- recruiter@pixelcraft.com / recruiter123

---

## 📊 View Database Tables

### Option 1: MySQL Workbench (Easiest)
1. Open MySQL Workbench
2. Connect with password: `abhishek11`
3. Click on `placement_db` database
4. Expand Tables
5. Right-click any table → "Select Rows"

### Option 2: Command Line
```powershell
& "C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe" -u root -pabhishek11 placement_db -e "SELECT * FROM students;"
```

```powershell
& "C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe" -u root -pabhishek11 placement_db -e "SELECT * FROM admins;"
```

```powershell
& "C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe" -u root -pabhishek11 placement_db -e "SELECT * FROM applications;"
```

---

## 🛑 How to Stop the Project

Press `Ctrl + C` in each terminal to stop:
1. Stop Backend (Terminal 1)
2. Stop Frontend (Terminal 2)

---

## 🔄 If You Need to Rebuild Backend

If you made changes to Java code:

```powershell
cd backend
mvn clean install -DskipTests
```

Then restart the backend.

---

## ⚡ Quick Commands Reference

### Check if Backend is Running
```powershell
curl http://localhost:8080/api/jobs
```

### Check if Frontend is Running
Open browser: http://localhost:3000

### Check MySQL Status
```powershell
Get-Service -Name MySQL80
```

### Restart Everything
1. `Ctrl + C` in both terminals
2. Re-run backend command
3. Re-run frontend command

---

## 📁 Project Structure

```
Your current terminals should be:

Terminal 1 (Backend):
C:\...\backend> java -jar target\student-placement-system-1.0.0.jar

Terminal 2 (Frontend):
C:\...\frontend> python -m http.server 3000
```

---

## 🎯 What You Can Do

### As Student:
- ✅ Login/Register
- ✅ View all jobs
- ✅ Search and filter jobs
- ✅ Apply to jobs
- ✅ Track application status
- ✅ Edit profile

### As Admin/Recruiter:
- ✅ Login to admin portal
- ✅ View all applications
- ✅ Review applications
- ✅ Change application status (Applied, Under Review, Shortlisted, Rejected, Selected)
- ✅ Add review notes
- ✅ Post new jobs
- ✅ View analytics
- ✅ Manage students

---

## 📸 Demo Flow

1. **Login as Student** (anushka@example.com / anushka123)
   - See dashboard with statistics
   - Browse available jobs
   - Apply to a job
   - View your applications

2. **Login as Admin** (admin@placement.com / admin123)
   - See admin dashboard
   - Review applications
   - Change status to "Shortlisted" or "Selected"
   - Add review notes
   - View analytics

3. **Login as Student Again**
   - See updated application status!

---

## ❗ Troubleshooting

### "Port 8080 already in use"
```powershell
Get-NetTCPConnection -LocalPort 8080 | Select-Object OwningProcess
Stop-Process -Id <ProcessID> -Force
```

### "Port 3000 already in use"
Use a different port:
```powershell
python -m http.server 3001
```
Then access: http://localhost:3001/index.html

### "MySQL Connection Failed"
```powershell
Start-Service -Name MySQL80
```

### Backend Won't Start
Check if jar file exists:
```powershell
Test-Path backend\target\student-placement-system-1.0.0.jar
```

If not, rebuild:
```powershell
cd backend
mvn clean install -DskipTests
```

---

## 🎓 Summary

**To run your project every time:**

1. **Terminal 1:** Backend
   ```powershell
   cd backend
   java -jar target\student-placement-system-1.0.0.jar
   ```

2. **Terminal 2:** Frontend
   ```powershell
   cd frontend
   python -m http.server 3000
   ```

3. **Browser:**
   - Student: http://localhost:3000/index.html
   - Admin: http://localhost:3000/admin.html

That's it! Your project is running! 🚀
