# Deployment Guide - Student Placement Management System

## ⚠️ Important Note About Vercel Deployment

**Vercel is great for frontend** but has limitations for this project because:
- ❌ Vercel doesn't support **Java/Spring Boot** backend directly
- ❌ Vercel doesn't provide **MySQL database** hosting
- ❌ This is a full-stack app with backend + database dependency

## ✅ Recommended Deployment Options

I'll provide **3 deployment strategies** based on your needs:

---

## Option 1: Deploy Frontend on Vercel + Backend Elsewhere (RECOMMENDED)

This splits deployment:
- **Frontend (HTML/CSS/JS)** → Vercel (FREE)
- **Backend (Spring Boot)** → Railway/Render (FREE tier available)
- **Database (MySQL)** → Railway/Clever Cloud (FREE tier available)

### Step-by-Step:

### A. Deploy Backend to Railway (Free)

**1. Create Railway Account**
- Go to https://railway.app/
- Sign up with GitHub

**2. Prepare Backend for Deployment**

Create `Procfile` in backend folder:
```powershell
cd backend
New-Item -Path "Procfile" -ItemType File
```

Add this content:
```
web: java -jar target/student-placement-system-1.0.0.jar
```

**3. Update application.properties**

Edit `backend/src/main/resources/application.properties`:
```properties
# Use environment variables for production
server.port=${PORT:8080}
spring.datasource.url=${DATABASE_URL:jdbc:mysql://localhost:3306/placement_db?createDatabaseIfNotExist=true&useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC}
spring.datasource.username=${DB_USERNAME:root}
spring.datasource.password=${DB_PASSWORD:abhishek11}
spring.datasource.driver-class-name=com.mysql.cj.jdbc.Driver

spring.jpa.hibernate.ddl-auto=update
spring.jpa.show-sql=true
spring.jpa.properties.hibernate.dialect=org.hibernate.dialect.MySQLDialect
```

**4. Deploy to Railway**
- Click "New Project"
- Select "Deploy from GitHub repo"
- Connect your GitHub account
- Select your repository
- Railway auto-detects Spring Boot
- Add MySQL database from Railway marketplace
- Deploy!

**Note your backend URL**: e.g., `https://your-app.railway.app`

### B. Deploy Frontend to Vercel

**1. Create Vercel Account**
- Go to https://vercel.com/
- Sign up with GitHub

**2. Update API URLs in Frontend**

Edit `frontend/script.js` and `frontend/admin-script.js`:
```javascript
// Change this line:
const API_BASE = 'http://localhost:8080/api';

// To your Railway backend URL:
const API_BASE = 'https://your-app.railway.app/api';
```

**3. Create vercel.json**
```json
{
  "version": 2,
  "builds": [
    {
      "src": "frontend/**",
      "use": "@vercel/static"
    }
  ],
  "routes": [
    {
      "src": "/(.*)",
      "dest": "/frontend/$1"
    }
  ]
}
```

**4. Deploy to Vercel**
- Import your GitHub repository
- Root directory: `frontend`
- Click Deploy

**Your URLs:**
- Student Portal: `https://your-app.vercel.app/index.html`
- Admin Portal: `https://your-app.vercel.app/admin.html`

---

## Option 2: Deploy Everything on Render (Easiest - All in One)

Render supports Java backend + MySQL + static frontend!

### Step-by-Step:

**1. Create Render Account**
- Go to https://render.com/
- Sign up with GitHub

**2. Deploy MySQL Database**
- Click "New +"
- Select "PostgreSQL" or use external MySQL (PlanetScale)
- Note the connection details

**3. Deploy Spring Boot Backend**
- Click "New +"
- Select "Web Service"
- Connect GitHub repo
- Settings:
  - **Root Directory**: `backend`
  - **Build Command**: `mvn clean install -DskipTests`
  - **Start Command**: `java -jar target/student-placement-system-1.0.0.jar`
  - **Environment Variables**:
    - `DATABASE_URL`: Your MySQL connection string
    - `DB_USERNAME`: Your DB username
    - `DB_PASSWORD`: Your DB password

**4. Deploy Frontend**
- Click "New +"
- Select "Static Site"
- Root Directory: `frontend`
- Publish Directory: `frontend`

---

## Option 3: Deploy on Railway (Complete Full-Stack)

Railway supports everything in one place!

### Step-by-Step:

**1. Push Code to GitHub**

```powershell
cd C:\Users\abhis\Downloads\student-placement-management-system-main\student-placement-management-system-main

git init
git add .
git commit -m "Initial commit - Student Placement System"
```

Create a new repository on GitHub, then:
```powershell
git remote add origin https://github.com/YOUR_USERNAME/placement-system.git
git branch -M main
git push -u origin main
```

**2. Deploy to Railway**
- Go to https://railway.app/
- Click "New Project"
- Select "Deploy from GitHub repo"
- Choose your repository
- Railway detects Spring Boot automatically

**3. Add MySQL Database**
- In Railway dashboard
- Click "New"
- Select "Database" → "MySQL"
- Railway provides connection string

**4. Configure Environment Variables**
- In Railway, go to your service
- Click "Variables"
- Add:
  - `DATABASE_URL`: (auto-provided by Railway)
  - `PORT`: 8080

**5. Deploy Frontend**
- Add a new service for static frontend
- Or use Railway's built-in static hosting

---

## Option 4: Heroku (Paid - But Popular)

Heroku used to have free tier, now requires payment (~$5/month minimum)

### Quick Steps:
1. Install Heroku CLI
2. Login: `heroku login`
3. Create app: `heroku create placement-system`
4. Add MySQL: `heroku addons:create jawsdb:kitefin`
5. Deploy: `git push heroku main`

---

## 🎯 My Recommendation for You

**Best Option: Railway (Option 3)**

Why?
✅ FREE tier available
✅ Supports Java + MySQL
✅ Auto-deployment from GitHub
✅ Easy to set up
✅ Good for learning

### Quick Railway Deployment (5 Minutes)

**1. Push to GitHub first:**
```powershell
# Navigate to project
cd student-placement-management-system-main

# Initialize git
git init
git add .
git commit -m "Student Placement Management System"

# Create repo on GitHub, then:
git remote add origin YOUR_GITHUB_REPO_URL
git push -u origin main
```

**2. Go to Railway.app**
- Sign up with GitHub
- New Project → Deploy from GitHub
- Select your repo
- Add MySQL database
- Deploy!

**3. Get your URL**
Railway gives you: `https://your-app.railway.app`

---

## Alternative: Local Network Access (No Cloud Deployment)

If you want others to access your local setup:

### Using ngrok (Easiest for Demo)

**1. Download ngrok**
- Go to https://ngrok.com/
- Sign up and download

**2. Expose Backend**
```powershell
ngrok http 8080
```
You'll get: `https://abc123.ngrok.io`

**3. Update Frontend API URLs**
Change `API_BASE` in frontend files to your ngrok URL

**4. Share the Link**
Anyone can access your app through the ngrok URL!

**Note:** Free ngrok URLs change every time you restart

---

## Files You Need to Create for Deployment

### 1. `.gitignore` (Root directory)
```
# Backend
backend/target/
backend/.mvn/
backend/mvnw
backend/mvnw.cmd

# IDE
.vscode/
.idea/
*.iml

# OS
.DS_Store
Thumbs.db

# Environment
.env
*.log
```

### 2. `Procfile` (Backend directory for Heroku/Railway)
```
web: java -jar target/student-placement-system-1.0.0.jar
```

### 3. `vercel.json` (Root directory if using Vercel for frontend)
```json
{
  "version": 2,
  "builds": [
    {
      "src": "frontend/**",
      "use": "@vercel/static"
    }
  ]
}
```

---

## Troubleshooting Deployment

### Issue: CORS Errors
**Solution:** Update CORS config in backend:
```java
@CrossOrigin(origins = "https://your-frontend-url.vercel.app")
```

### Issue: Database Connection Failed
**Solution:** Check environment variables are set correctly in deployment platform

### Issue: Build Failed
**Solution:** Make sure pom.xml is correct and Java version matches (17)

---

## Post-Deployment: Update Login Credentials

After deployment, you may want to:
1. Change default passwords
2. Add more sample data
3. Update database through deployed admin panel

---

## Summary

**For Quick Demo:** Use **ngrok** (localhost tunnel)
**For Proper Deployment:** Use **Railway** (full-stack, free tier)
**For Portfolio:** Deploy frontend on **Vercel** + backend on **Railway**

Let me know which option you want to proceed with, and I'll help you deploy step by step!
