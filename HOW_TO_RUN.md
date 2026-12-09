# How to Run Student Placement Management System in VS Code

## Prerequisites

Before running the project, ensure you have the following installed:

### Required Software
1. **Visual Studio Code** - Download from https://code.visualstudio.com/
2. **Java JDK 17 or higher** - Download from https://www.oracle.com/java/technologies/downloads/
3. **Maven** - Download from https://maven.apache.org/download.cgi
4. **MySQL 8.0+** - Download from https://dev.mysql.com/downloads/
5. **Python 3.x** - Download from https://www.python.org/downloads/

### VS Code Extensions (Recommended)
1. **Extension Pack for Java** (Microsoft)
2. **Spring Boot Extension Pack** (VMware)
3. **MySQL** (cweijan)
4. **Live Server** (Ritwick Dey) - Alternative to Python server

## Step-by-Step Setup Guide

### Step 1: Open Project in VS Code

1. Open VS Code
2. Click **File** → **Open Folder**
3. Navigate to: `C:\Users\abhis\Downloads\student-placement-management-system-main\student-placement-management-system-main`
4. Click **Select Folder**

### Step 2: Verify MySQL Database

1. Open a new terminal in VS Code: **Terminal** → **New Terminal** (or press `Ctrl + Shift + ~`)

2. Check if MySQL is running:
```powershell
Get-Service -Name MySQL* | Select-Object Name, Status
```

3. If MySQL is not running, start it:
```powershell
Start-Service -Name MySQL80
```

4. Verify database setup:
```powershell
& "C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe" -u root -pabhishek11 -e "SHOW DATABASES;"
```

5. Check if `placement_db` exists:
```powershell
& "C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe" -u root -pabhishek11 -e "USE placement_db; SHOW TABLES;"
```

### Step 3: Run the Backend (Spring Boot)

#### Option A: Using VS Code Terminal

1. Open a new terminal in VS Code
2. Navigate to backend directory:
```powershell
cd student-placement-management-system-main\backend
```

3. Build the project (first time only or after code changes):
```powershell
mvn clean install -DskipTests
```

4. Run the Spring Boot application:
```powershell
java -jar target\student-placement-system-1.0.0.jar
```

Wait for the message: `Started PlacementApplication in X seconds`

The backend will run on: **http://localhost:8080**

#### Option B: Using VS Code Spring Boot Dashboard

1. Install **Spring Boot Extension Pack** if not already installed
2. Open the **Spring Boot Dashboard** panel (left sidebar)
3. You should see `student-placement-system` listed
4. Click the ▶️ play button next to it
5. The application will start in the integrated terminal

#### Option C: Using Maven Command

1. Open terminal in backend directory
2. Run:
```powershell
mvn spring-boot:run
```

### Step 4: Run the Frontend

#### Option A: Using Python HTTP Server

1. Open a **NEW** terminal in VS Code: **Terminal** → **New Terminal**
2. Navigate to frontend directory:
```powershell
cd student-placement-management-system-main\frontend
```

3. Start the HTTP server:
```powershell
python -m http.server 3000
```

The frontend will be available at: **http://localhost:3000**

#### Option B: Using Live Server Extension

1. Install **Live Server** extension in VS Code
2. Open `frontend/index.html` in VS Code
3. Right-click in the editor and select **Open with Live Server**
4. The page will open in your default browser

**Note**: If using Live Server, it will run on port 5500 by default

### Step 5: Access the Application

#### Student Portal
- **URL**: http://localhost:3000/index.html
- **Demo Login**:
  - Email: `anushka@example.com`
  - Password: `anushka123`

#### Admin/Recruiter Portal
- **URL**: http://localhost:3000/admin.html
- **Demo Logins**:
  - **Admin**: `admin@placement.com` / `admin123`
  - **Recruiter**: `recruiter@technova.com` / `recruiter123`

## Folder Structure in VS Code

```
student-placement-management-system-main/
├── backend/
│   ├── src/
│   │   └── main/
│   │       ├── java/com/placement/     # Java source files
│   │       └── resources/
│   │           └── application.properties  # Database config
│   ├── target/                          # Compiled files
│   │   └── student-placement-system-1.0.0.jar
│   └── pom.xml                          # Maven dependencies
├── frontend/
│   ├── index.html                       # Student portal
│   ├── admin.html                       # Admin portal
│   ├── script.js                        # Student JavaScript
│   ├── admin-script.js                  # Admin JavaScript
│   └── style.css                        # Styling
├── database/
│   ├── schema.sql                       # Database schema
│   └── sample-data.sql                  # Sample data
└── README.md                            # Project documentation
```

## VS Code Terminal Management

You'll need **3 terminals** running simultaneously:

### Terminal 1: Backend Server
```powershell
cd backend
java -jar target\student-placement-system-1.0.0.jar
```
Status: Keep running ✅

### Terminal 2: Frontend Server
```powershell
cd frontend
python -m http.server 3000
```
Status: Keep running ✅

### Terminal 3: Commands/Testing
Use this for:
- Database queries
- Git commands
- Maven builds
- Testing API endpoints

**Tip**: Click the **+** button in the terminal panel to add new terminals

## Quick Commands Reference

### Build Backend
```powershell
cd backend
mvn clean install -DskipTests
```

### Start Backend
```powershell
cd backend
java -jar target\student-placement-system-1.0.0.jar
```

### Start Frontend
```powershell
cd frontend
python -m http.server 3000
```

### Check MySQL Connection
```powershell
& "C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe" -u root -pabhishek11 -e "USE placement_db; SELECT COUNT(*) FROM students;"
```

### View Backend Logs
The logs appear directly in the terminal where the backend is running

### Stop Servers
- Press `Ctrl + C` in the terminal where the server is running
- Or click the 🗑️ trash icon on the terminal

## Testing the API in VS Code

### Option 1: Using REST Client Extension

1. Install **REST Client** extension
2. Create a new file: `test-api.http`
3. Add test requests:

```http
### Get all jobs
GET http://localhost:8080/api/jobs

### Get student by ID
GET http://localhost:8080/api/students/1

### Login as student
POST http://localhost:8080/api/auth/login
Content-Type: application/json

{
  "email": "anushka@example.com",
  "password": "anushka123"
}

### Admin login
POST http://localhost:8080/api/auth/admin/login
Content-Type: application/json

{
  "email": "admin@placement.com",
  "password": "admin123"
}

### Get all applications
GET http://localhost:8080/api/applications
```

4. Click **Send Request** above each request

### Option 2: Using Thunder Client Extension

1. Install **Thunder Client** extension
2. Open Thunder Client from the sidebar
3. Create a new request
4. Test your endpoints

## Common Issues and Solutions

### Issue 1: Port 8080 Already in Use
**Error**: "Port 8080 is already in use"

**Solution**:
```powershell
# Find process using port 8080
Get-NetTCPConnection -LocalPort 8080 | Select-Object -Property OwningProcess

# Kill the process (replace PID with actual process ID)
Stop-Process -Id <PID> -Force
```

### Issue 2: MySQL Connection Failed
**Error**: "Unable to connect to database"

**Solution**:
1. Check if MySQL is running:
```powershell
Get-Service -Name MySQL80
```

2. Start MySQL if stopped:
```powershell
Start-Service -Name MySQL80
```

3. Verify credentials in `backend/src/main/resources/application.properties`:
```properties
spring.datasource.username=${DB_USERNAME:root}
spring.datasource.password=${DB_PASSWORD:abhishek11}
```

### Issue 3: Maven Build Failed
**Error**: "mvn: command not found"

**Solution**:
1. Verify Maven installation:
```powershell
mvn -version
```

2. If not installed, download Maven and add to PATH
3. Or use VS Code's integrated Maven through Java Extension Pack

### Issue 4: Python Not Found
**Error**: "python: command not found"

**Solution**:
1. Check if Python is installed:
```powershell
python --version
```

2. If installed but not recognized, try:
```powershell
py -m http.server 3000
```

3. Or use **Live Server** extension instead

### Issue 5: Database Tables Not Found
**Error**: "Table 'placement_db.students' doesn't exist"

**Solution**:
1. Run schema creation:
```powershell
Get-Content "database\schema.sql" | & "C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe" -u root -pabhishek11
```

2. Load sample data:
```powershell
Get-Content "database\sample-data.sql" | & "C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe" -u root -pabhishek11
```

## Development Workflow in VS Code

### 1. Making Changes to Backend
```bash
# Make your changes to Java files
# Save the files
# Stop the running backend (Ctrl+C)
# Rebuild
mvn clean install -DskipTests
# Restart
java -jar target\student-placement-system-1.0.0.jar
```

### 2. Making Changes to Frontend
- Simply save your HTML/CSS/JS files
- Refresh the browser (F5)
- Changes appear immediately (no rebuild needed)

### 3. Database Changes
- Edit `schema.sql` or `sample-data.sql`
- Re-run the SQL files through MySQL
- Restart the backend

## Useful VS Code Shortcuts

- **Open Terminal**: `Ctrl + ~`
- **New Terminal**: `Ctrl + Shift + ~`
- **Split Terminal**: Click the split icon in terminal panel
- **Close Terminal**: `Ctrl + D` or click trash icon
- **Toggle Sidebar**: `Ctrl + B`
- **Quick Open File**: `Ctrl + P`
- **Search in Files**: `Ctrl + Shift + F`
- **Format Document**: `Shift + Alt + F`

## Recommended VS Code Settings

Add to `.vscode/settings.json`:

```json
{
  "java.configuration.updateBuildConfiguration": "automatic",
  "spring-boot.ls.checkjdk": false,
  "editor.formatOnSave": true,
  "files.autoSave": "afterDelay",
  "terminal.integrated.defaultProfile.windows": "PowerShell"
}
```

## Project Status Check

Run these commands to verify everything is working:

```powershell
# Check backend is running
curl http://localhost:8080/api/jobs

# Or in browser, visit:
# http://localhost:8080/api/jobs
```

If you see JSON data, backend is working! ✅

## Summary

**To run the complete project:**

1. Open project folder in VS Code
2. Open 2 terminals
3. Terminal 1: Run backend
   ```powershell
   cd backend
   java -jar target\student-placement-system-1.0.0.jar
   ```
4. Terminal 2: Run frontend
   ```powershell
   cd frontend
   python -m http.server 3000
   ```
5. Open browser:
   - Students: http://localhost:3000/index.html
   - Admins: http://localhost:3000/admin.html

**Both servers must be running simultaneously!**

## Support

If you encounter any issues:
1. Check the terminal logs for error messages
2. Verify all prerequisites are installed
3. Ensure MySQL is running
4. Confirm ports 8080 and 3000 are available
5. Review the Common Issues section above

Happy coding! 🚀
