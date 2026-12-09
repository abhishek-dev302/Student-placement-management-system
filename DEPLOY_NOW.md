# 🚀 DEPLOY YOUR PROJECT NOW - 3 Simple Steps!

## ✅ Step 1: Get Your ngrok Token (1 minute)

### A. Go to ngrok website
1. Open browser and go to: https://dashboard.ngrok.com/signup
2. Sign up with Google/GitHub (fastest) or email
3. After login, you'll see your authtoken automatically

### B. Copy your authtoken
It looks like: `2abc123def456_xyz789ABC123`

---

## ✅ Step 2: Authenticate ngrok (30 seconds)

Open a NEW terminal in VS Code and run:

```powershell
ngrok config add-authtoken YOUR_TOKEN_HERE
```

**Example:**
```powershell
ngrok config add-authtoken 2abc123def456_xyz789ABC123
```

You'll see: `Authtoken saved to configuration file`

---

## ✅ Step 3: Deploy Backend (30 seconds)

### A. Make sure backend is running
Check if it's already running:
```powershell
curl http://localhost:8080/api/jobs
```

If you see JSON data, backend is running! ✅

If not, start it:
```powershell
cd student-placement-management-system-main\backend
java -jar target\student-placement-system-1.0.0.jar
```

### B. Open ngrok tunnel
Open a NEW terminal and run:
```powershell
ngrok http 8080
```

### C. YOU'LL GET YOUR PUBLIC URL! 🎉

You'll see something like:
```
Forwarding  https://1234-abc-def.ngrok-free.app -> http://localhost:8080
```

**COPY THIS URL!** This is your public backend URL.

---

## ✅ Step 4: Update Frontend API URL (1 minute)

### A. Edit script.js
Open: `frontend/script.js`

Find line 3:
```javascript
const API_BASE = 'http://localhost:8080/api';
```

Change to your ngrok URL:
```javascript
const API_BASE = 'https://1234-abc-def.ngrok-free.app/api';
```

Save the file!

### B. Edit admin-script.js
Open: `frontend/admin-script.js`

Find line 3:
```javascript
const API_BASE = 'http://localhost:8080/api';
```

Change to your ngrok URL:
```javascript
const API_BASE = 'https://1234-abc-def.ngrok-free.app/api';
```

Save the file!

---

## ✅ Step 5: Deploy Frontend (30 seconds)

### Option A: Keep using Python server (EASIEST)
Your frontend is already running on http://localhost:3000

Just share: http://localhost:3000/index.html

### Option B: Use ngrok for frontend too
Open another terminal:
```powershell
ngrok http 3000
```

You'll get another URL like: `https://5678-xyz.ngrok-free.app`

---

## 🎉 YOUR PROJECT IS NOW LIVE!

### Share these URLs with anyone:

**If using ngrok for frontend:**
- Student Portal: `https://your-frontend-ngrok-url.ngrok-free.app/index.html`
- Admin Portal: `https://your-frontend-ngrok-url.ngrok-free.app/admin.html`

**Demo Accounts:**

**Students:**
- anushka@example.com / anushka123
- rahul@example.com / rahul123
- priya@example.com / priya123
- amit@example.com / amit123

**Admins/Recruiters:**
- admin@placement.com / admin123
- recruiter@technova.com / recruiter123
- recruiter@pixelcraft.com / recruiter123

---

## 📱 What's Running:

You need 3 terminals running:

**Terminal 1:** Backend (Spring Boot)
```powershell
java -jar backend/target/student-placement-system-1.0.0.jar
```

**Terminal 2:** ngrok for backend
```powershell
ngrok http 8080
```

**Terminal 3:** Frontend (Python server)
```powershell
cd frontend
python -m http.server 3000
```

**Terminal 4 (Optional):** ngrok for frontend
```powershell
ngrok http 3000
```

---

## 🎯 Quick Summary

1. ✅ ngrok installed
2. ⏳ Get token from: https://dashboard.ngrok.com/signup
3. ⏳ Run: `ngrok config add-authtoken YOUR_TOKEN`
4. ⏳ Run: `ngrok http 8080`
5. ⏳ Update API_BASE in frontend files
6. ✅ Share your ngrok URLs!

---

## ⚠️ Important Notes

- **Free ngrok:** URL changes when you restart
- **Session:** Lasts 2 hours, then reconnect
- **Keep running:** Don't close terminals!

## 🔄 To Stop Deployment

Press `Ctrl + C` in each terminal to stop servers

---

## Need Help?

If you get stuck:
1. Make sure backend is running (check http://localhost:8080/api/jobs)
2. Make sure you authenticated ngrok
3. Make sure you updated the API URLs in frontend files

Let me know when you have your authtoken and I'll help you with the next steps!
