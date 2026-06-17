# Quick Start Guide

Follow these steps to get the Student Management System running on your local machine.

## Prerequisites
- **Node.js** v14+ (Download from https://nodejs.org)
- **MongoDB** (Download from https://www.mongodb.com/try/download/community)
- **Git** (Optional, but recommended)

⚠️ **IMPORTANT:** See [MONGODB_SETUP.md](MONGODB_SETUP.md) for detailed MongoDB installation and setup instructions!

## Step-by-Step Setup

### ✅ Dependencies Already Installed!

npm install has been completed for both backend and frontend. You're ready to run the application!

### Option 1: Quick Start with Batch Files (Easiest for Windows)

**Step 1: Start MongoDB (in a terminal)**
```powershell
mongod
```

**Step 2: Start Backend**
- Double-click `start-backend.bat` in the project folder
- Or from PowerShell: `.\start-backend.bat`
- Server will run on: http://localhost:5000

**Step 3: Start Frontend**
- Double-click `start-frontend.bat` in the project folder (in a new terminal)
- Or from PowerShell: `.\start-frontend.bat`
- App will open at: http://localhost:3000

### Option 2: Manual PowerShell Commands

**Step 1: Start MongoDB**
```powershell
mongod
```

**Step 2: Backend Setup (Terminal 1)**

```powershell
cd "c:\Users\SASANK\OneDrive\Desktop\student management\backend"
npm run dev
```

Server will start at `http://localhost:5000`

**Step 3: Frontend Setup (Terminal 2)**

```powershell
cd "c:\Users\SASANK\OneDrive\Desktop\student management\frontend"
npm start
```

Application will open at `http://localhost:3000`

## Test Credentials

After registration, use these test accounts:

**Admin User:**
- Email: admin@test.com
- Password: admin123
- Role: admin

**Mentor User:**
- Email: mentor@test.com
- Password: mentor123
- Role: mentor

**Student User:**
- Email: student@test.com
- Password: student123
- Role: student

## Key Features to Try

### As a Student:
1. Login with student credentials
2. Go to "My Profile" dashboard
3. View your personal information
4. Edit your profile
5. Check your academic performance metrics

### As a Mentor:
1. Login with mentor credentials
2. Go to "Mentor Dashboard"
3. View assigned students (if any)
4. Click on a student to evaluate
5. Fill in evaluation scores
6. Submit feedback

### As an Admin:
1. Login with admin credentials
2. Can access mentor dashboard
3. Can manage users and assignments

## Important Files

**Backend Configuration:**
- `backend/.env` - Environment variables
- `backend/src/server.js` - Main server file
- `backend/src/models/` - Database schemas
- `backend/src/routes/` - API endpoints

**Frontend Configuration:**
- `frontend/.env` - API URL configuration
- `frontend/src/App.js` - Main app component
- `frontend/src/pages/` - Page components
- `frontend/src/services/api.js` - API service

## Troubleshooting

### Port Already in Use
```powershell
# Kill process on port 5000
netstat -ano | findstr :5000
taskkill /PID <PID> /F
```

### MongoDB Connection Error
- Ensure MongoDB is running (`mongod` command)
- Check connection string in `backend/.env`
- If using MongoDB Atlas, ensure IP whitelist includes your IP

### CORS Errors
- Backend and Frontend might not be on same port
- Check `frontend/.env` has correct API URL
- Verify CORS is enabled in backend

### Module Not Found
- Delete `node_modules` and `package-lock.json`
- Run `npm install` again

## Next Steps

1. **Customize branding** in `frontend/src/pages/Home.js`
2. **Add more student fields** in database models
3. **Deploy to production** (see DEPLOYMENT.md)
4. **Add email notifications** for evaluations
5. **Create admin dashboard** for user management
6. **Add charts and analytics** for performance tracking

## Documentation

- Complete guide: `README.md`
- Backend details: `backend/README.md`
- Frontend details: `frontend/README.md`
- Deployment guide: `DEPLOYMENT.md`

## Support

For detailed information about APIs and features, refer to the main README.md file in the project root.

---

**Ready to explore? Start by logging in and creating your first student profile!** 🎓
