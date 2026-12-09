# Quick Deployment Using ngrok - LIVE NOW!

## What I'm Deploying

I've chosen **ngrok** for instant deployment because:
- ✅ Fastest (2 minutes setup)
- ✅ No code changes needed
- ✅ Works with existing local setup
- ✅ Free to use
- ✅ Anyone can access with the URL

## Installation & Setup Steps

### Step 1: Download ngrok

1. Go to: https://ngrok.com/download
2. Click "Download for Windows"
3. OR download directly: https://bin.equinox.io/c/bNyj1mQVY4c/ngrok-v3-stable-windows-amd64.zip

### Step 2: Extract & Install

1. Extract the downloaded ZIP file
2. Move `ngrok.exe` to: `C:\ngrok\`
3. Or keep it in Downloads folder

### Step 3: Sign up for Free Account

1. Go to: https://dashboard.ngrok.com/signup
2. Sign up (free account)
3. Copy your authtoken from: https://dashboard.ngrok.com/get-started/your-authtoken

### Step 4: Authenticate ngrok

Open PowerShell and run:
```powershell
# If you put ngrok in C:\ngrok\
C:\ngrok\ngrok.exe config add-authtoken YOUR_TOKEN_HERE

# If ngrok is in Downloads
C:\Users\abhis\Downloads\ngrok.exe config add-authtoken YOUR_TOKEN_HERE
```

## Deployment Commands

### Option A: Quick Deploy (If ngrok is installed)

**1. Make sure your backend is running:**
```powershell
# Check if backend is running
curl http://localhost:8080/api/jobs
```

**2. Expose backend with ngrok:**
```powershell
ngrok http 8080
```

**3. You'll get a URL like:**
```
https://abc-123-def.ngrok-free.app
```

**4. Update frontend to use this URL:**

Edit both files:
- `frontend/script.js` line 3
- `frontend/admin-script.js` line 3

Change:
```javascript
const API_BASE = 'http://localhost:8080/api';
```

To:
```javascript
const API_BASE = 'https://YOUR-NGROK-URL.ngrok-free.app/api';
```

**5. Your app is LIVE!**
- Student Portal: http://localhost:3000/index.html
- Admin Portal: http://localhost:3000/admin.html

Share these URLs with anyone!

---

## Alternative: Manual Installation

If ngrok isn't installed, follow these steps:

### 1. Download ngrok
```powershell
# Download ngrok
Invoke-WebRequest -Uri "https://bin.equinox.io/c/bNyj1mQVY4c/ngrok-v3-stable-windows-amd64.zip" -OutFile "$env:USERPROFILE\Downloads\ngrok.zip"
```

### 2. Extract
```powershell
Expand-Archive -Path "$env:USERPROFILE\Downloads\ngrok.zip" -DestinationPath "$env:USERPROFILE\Downloads\ngrok" -Force
```

### 3. Run ngrok
```powershell
cd $env:USERPROFILE\Downloads\ngrok
.\ngrok.exe http 8080
```

---

## After Deployment

### What You'll Have:

1. **Backend URL (via ngrok):**
   - Example: `https://abc-123.ngrok-free.app`
   - This exposes your Spring Boot backend to the internet

2. **Frontend URLs:**
   - Student Portal: Your ngrok URL + `/index.html`
   - Admin Portal: Your ngrok URL + `/admin.html`

### Share These Links:

Anyone can access your app with:
- **Student Portal**: `https://your-ngrok-url.ngrok-free.app/index.html`
- **Admin Portal**: `https://your-ngrok-url.ngrok-free.app/admin.html`

### Demo Accounts to Share:

**Students:**
- anushka@example.com / anushka123
- rahul@example.com / rahul123

**Admins:**
- admin@placement.com / admin123
- recruiter@technova.com / recruiter123

---

## Important Notes

⚠️ **Keep these running:**
- Your backend (Spring Boot) on port 8080
- Your frontend (Python server) on port 3000
- ngrok tunnel

⚠️ **Free tier limitations:**
- URL changes when you restart ngrok
- Session timeout after 2 hours of inactivity
- Limited bandwidth

⚠️ **To keep URL permanent:**
- Upgrade to ngrok paid plan ($8/month)
- Or use Railway for permanent deployment

---

## Troubleshooting

### ngrok shows "ERR_NGROK_108"
**Solution:** You need to authenticate:
```powershell
ngrok config add-authtoken YOUR_TOKEN
```

### Backend not accessible
**Solution:** Make sure backend is running:
```powershell
curl http://localhost:8080/api/jobs
```

### CORS errors
**Solution:** Backend CORS is already configured for all origins

---

## Next Steps

Want a **permanent URL** that doesn't change?

I can deploy to **Railway** next, which gives you:
- ✅ Permanent URL
- ✅ No need to keep local servers running
- ✅ Professional deployment
- ✅ Still FREE tier

Let me know if you want me to do Railway deployment next!
