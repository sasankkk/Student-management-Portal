# MongoDB Atlas Setup (Cloud Database - No Installation Needed!)

## Quick Setup (5 minutes)

### Step 1: Create Free Account
1. Go to: https://www.mongodb.com/cloud/atlas
2. Click "Start free"
3. Sign up with your email

### Step 2: Create a Cluster
1. Click "Create a Deployment"
2. Select "M0 Shared" (Free tier)
3. Choose any cloud provider and region
4. Click "Create Deployment"
5. Wait ~3-5 minutes for cluster to be ready

### Step 3: Create Database User
1. Go to "Database Access" (left sidebar)
2. Click "Add New Database User"
3. Create username: `admin`
4. Create password: `your_secure_password_here`
5. Click "Add User"

### Step 4: Allow Network Access
1. Go to "Network Access" (left sidebar)
2. Click "Add IP Address"
3. Click "Allow Access from Anywhere" (for development)
4. Confirm

### Step 5: Get Connection String
1. Go to "Databases" (left sidebar)
2. Click "Connect" on your cluster
3. Select "Drivers"
4. Copy the connection string
5. It will look like:
   ```
   mongodb+srv://admin:password@cluster.mongodb.net/student-management?retryWrites=true&w=majority
   ```

### Step 6: Update Backend Configuration
1. Open: `backend/.env`
2. Replace the MONGODB_URI with your connection string:
   ```
   MONGODB_URI=mongodb+srv://admin:your_password@your_cluster.mongodb.net/student-management?retryWrites=true&w=majority
   ```
3. Save the file

### Step 7: Restart Backend
```powershell
cd "c:\Users\SASANK\OneDrive\Desktop\student management\backend"
npm run dev
```

You should now see: ✅ "MongoDB connected successfully"

---

## That's It!

Your backend is now connected to MongoDB Atlas (cloud database).

No local MongoDB installation needed!

---

## Need Help?

- MongoDB Atlas Website: https://www.mongodb.com/cloud/atlas
- Documentation: https://docs.atlas.mongodb.com/

---

## Alternative: Install MongoDB Locally

If you prefer local MongoDB:

1. Download: https://www.mongodb.com/try/download/community
2. Install the MSI file
3. Start MongoDB: `mongod`
4. Use default connection string in .env

---

**MongoDB Atlas is recommended for easier setup!**
