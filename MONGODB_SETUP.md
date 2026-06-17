# MongoDB Setup Guide

## Option 1: Local MongoDB Installation (Recommended for Development)

### Windows

1. **Download MongoDB Community Edition**
   - Visit: https://www.mongodb.com/try/download/community
   - Select Windows
   - Download the MSI installer

2. **Install MongoDB**
   - Run the installer
   - Choose "Install MongoDB as a Service"
   - Default installation path: `C:\Program Files\MongoDB\Server\`

3. **Start MongoDB Service**
   ```powershell
   # MongoDB should start automatically as a service
   
   # Or manually start it:
   mongod
   
   # It will output:
   # Listening on localhost:27017
   ```

4. **Verify Installation**
   ```powershell
   mongo --version
   ```

---

## Option 2: MongoDB Atlas (Cloud - No Installation Needed)

### Free Cloud Database Setup

1. **Create MongoDB Atlas Account**
   - Go to: https://www.mongodb.com/cloud/atlas
   - Click "Start free"
   - Sign up with email

2. **Create a Cluster**
   - Select "Shared Cluster" (Free tier)
   - Choose a cloud provider and region
   - Create cluster

3. **Create Database User**
   - Go to "Database Access"
   - Click "Add New Database User"
   - Enter username and password
   - Save

4. **Get Connection String**
   - Go to "Database"
   - Click "Connect" on your cluster
   - Choose "Connect your application"
   - Copy the connection string

5. **Update Backend .env**
   ```
   MONGODB_URI=mongodb+srv://username:password@cluster.mongodb.net/student-management?retryWrites=true&w=majority
   ```

---

## How to Start MongoDB

### If Installed Locally

**Windows Command Prompt or PowerShell:**
```powershell
mongod
```

This will start MongoDB on `localhost:27017`

The output should show:
```
[initandlisten] listening on port 27017
```

**Keep this terminal open while running the application.**

---

## Troubleshooting

### Error: "mongod is not recognized"
- MongoDB is not installed or not in PATH
- Install MongoDB Community Edition
- Or use MongoDB Atlas (cloud)

### Error: "Address already in use"
- MongoDB is already running on port 27017
- Another instance is using the port

### Error: "Connection refused"
- MongoDB is not running
- Start mongod service
- Check .env MONGODB_URI is correct

---

## Verify MongoDB is Running

```powershell
# In a new terminal, check if MongoDB is listening:
netstat -ano | findstr :27017

# If it shows a listening port, MongoDB is running
```

---

## Using MongoDB Atlas Instead (Easier)

If you don't want to install MongoDB locally:

1. Create free account at https://www.mongodb.com/cloud/atlas
2. Create a cluster (takes ~10 minutes)
3. Get connection string
4. Update your backend `.env` file with the connection string
5. Done! No local installation needed

---

## Next Steps

1. Start MongoDB (local or use Atlas)
2. Update `backend/.env` if using Atlas
3. Start the backend: `npm run dev` (from backend folder)
4. Start the frontend: `npm start` (from frontend folder)

**See QUICKSTART.md for complete startup instructions**
