# 🚀 How to Start the Application

## 1️⃣ Start MongoDB FIRST

**This is required!** MongoDB must be running before you start the backend.

### If MongoDB is Installed Locally:

```powershell
mongod
```

The output should show:
```
[initandlisten] listening on port 27017
```

**Keep this terminal open!**

### If Using MongoDB Atlas (Cloud):

1. Update `backend/.env` with your connection string
2. MongoDB is already running in the cloud
3. Skip to Step 2

**See [MONGODB_SETUP.md](MONGODB_SETUP.md) for detailed setup instructions.**

---

## 2️⃣ Start the Backend (Terminal 1)

Open a **new terminal** and run:

```powershell
cd "c:\Users\SASANK\OneDrive\Desktop\student management\backend"
npm run dev
```

You should see:
```
Server running on port 5000
MongoDB connected successfully
```

✅ Backend is ready at: **http://localhost:5000**

**Keep this terminal open!**

---

## 3️⃣ Start the Frontend (Terminal 2)

Open **another new terminal** and run:

```powershell
cd "c:\Users\SASANK\OneDrive\Desktop\student management\frontend"
npm start
```

The browser will automatically open with the app at: **http://localhost:3000**

✅ Frontend is ready at: **http://localhost:3000**

---

## 📊 Terminal Setup

You need **3 terminals total**:

```
Terminal 1: mongod                              (MongoDB)
Terminal 2: cd backend; npm run dev             (Backend API)
Terminal 3: cd frontend; npm start              (Frontend React)
```

---

## 🎯 Quick Access Links

Once everything is running:

| Service | URL | Port |
|---------|-----|------|
| Frontend | http://localhost:3000 | 3000 |
| Backend API | http://localhost:5000 | 5000 |
| MongoDB | localhost:27017 | 27017 |

---

## ✅ You'll See These Messages When Ready

### MongoDB Running:
```
[initandlisten] waiting for connections on port 27017
```

### Backend Running:
```
Server running on port 5000
MongoDB connected successfully
```

### Frontend Running:
```
Compiled successfully!
You can now view student-management-frontend in the browser.
  Local:            http://localhost:3000
```

---

## 🧪 Test the Application

1. Open http://localhost:3000
2. You should see the home page
3. Click "Register"
4. Create a test account
5. Explore the application!

---

## 🛑 To Stop the Application

Press `Ctrl+C` in each terminal:

1. Stop Frontend (Terminal 3)
2. Stop Backend (Terminal 2)
3. Stop MongoDB (Terminal 1)

---

## ⚠️ Troubleshooting

### "MongoDB connection failed"
- Ensure `mongod` is running in Terminal 1
- Check MongoDB is installed: `mongod --version`
- See [MONGODB_SETUP.md](MONGODB_SETUP.md)

### "Port 5000 already in use"
- Another process is using port 5000
- Find and stop the process using that port
- Or change backend PORT in `.env`

### "Port 3000 already in use"
- Another React app might be running
- Close other development servers
- Kill process on port 3000

### "Cannot find module"
- Run `npm install` in the folder
- Delete `node_modules` and try again
- Clear npm cache: `npm cache clean --force`

---

## 🚀 You're All Set!

Everything is configured and ready to run. Just follow the 3 steps above!

For detailed information, see:
- [QUICKSTART.md](QUICKSTART.md) - Quick setup guide
- [MONGODB_SETUP.md](MONGODB_SETUP.md) - MongoDB installation
- [README.md](README.md) - Full documentation
