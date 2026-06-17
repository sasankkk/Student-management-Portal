# Deployment Guide

## Deploying the Student Management System

This guide covers deployment to various platforms.

## Backend Deployment

### Option 1: Deploy to Heroku

1. **Install Heroku CLI**
   ```bash
   npm install -g heroku
   heroku login
   ```

2. **Create Heroku App**
   ```bash
   cd backend
   heroku create student-management-api
   ```

3. **Set Environment Variables**
   ```bash
   heroku config:set MONGODB_URI=your_mongodb_atlas_uri
   heroku config:set JWT_SECRET=your_secret_key
   heroku config:set NODE_ENV=production
   ```

4. **Deploy**
   ```bash
   git push heroku main
   ```

### Option 2: Deploy to AWS EC2

1. Launch EC2 instance (Ubuntu)
2. Install Node.js and MongoDB
3. Clone repository
4. Install dependencies
5. Set environment variables
6. Run `npm start`
7. Use PM2 for process management
8. Configure security groups and domain

### Option 3: Deploy to DigitalOcean

1. Create Droplet (Ubuntu)
2. SSH into droplet
3. Install Node.js
4. Use MongoDB Atlas for database
5. Clone and deploy application
6. Use Nginx as reverse proxy

## Frontend Deployment

### Option 1: Deploy to Vercel

1. **Push to GitHub**
   ```bash
   git push origin main
   ```

2. **Connect to Vercel**
   - Go to https://vercel.com
   - Import your GitHub repository
   - Configure environment variables

3. **Deploy**
   - Vercel automatically deploys on push

### Option 2: Deploy to Netlify

1. **Build the project**
   ```bash
   npm run build
   ```

2. **Deploy**
   - Drag `build` folder to Netlify
   - Or connect GitHub repository

### Option 3: Deploy to AWS S3 + CloudFront

1. Build React app
2. Upload to S3 bucket
3. Configure CloudFront distribution
4. Update domain DNS

## Database Deployment

### MongoDB Atlas (Recommended)

1. Create cluster at https://atlas.mongodb.com
2. Create database user
3. Get connection string
4. Update backend `.env` with connection string
5. Configure IP whitelist

## Full Stack Deployment Example (AWS)

### Architecture
```
Route 53 (DNS)
    ↓
CloudFront (CDN)
    ↓
S3 (Frontend)
    ↓
API Gateway / Load Balancer
    ↓
EC2 (Node.js Backend)
    ↓
RDS / MongoDB Atlas (Database)
```

### Steps

1. **Deploy Frontend to S3 + CloudFront**
   ```bash
   npm run build
   aws s3 sync build/ s3://your-bucket-name
   ```

2. **Deploy Backend to EC2**
   ```bash
   # SSH into EC2
   ssh -i key.pem ec2-user@your-instance-ip
   
   # Install dependencies
   curl -fsSL https://deb.nodesource.com/setup_16.x | sudo -E bash -
   sudo apt-get install -y nodejs
   
   # Clone and setup
   git clone your-repo.git
   cd student-management/backend
   npm install
   
   # Create .env file
   echo "PORT=5000" > .env
   echo "MONGODB_URI=your-connection-string" >> .env
   echo "JWT_SECRET=your-secret" >> .env
   echo "NODE_ENV=production" >> .env
   
   # Install PM2
   sudo npm install -g pm2
   pm2 start src/server.js --name "student-api"
   pm2 startup
   pm2 save
   ```

3. **Configure Domain & SSL**
   - Point domain to CloudFront (frontend)
   - Create API subdomain pointing to backend
   - Use AWS Certificate Manager for SSL/TLS

## Docker Deployment (Optional)

### Dockerfile for Backend
```dockerfile
FROM node:16-alpine
WORKDIR /app
COPY package*.json ./
RUN npm install
COPY . .
EXPOSE 5000
CMD ["npm", "start"]
```

### Docker Compose
```yaml
version: '3'
services:
  backend:
    build: ./backend
    ports:
      - "5000:5000"
    environment:
      - MONGODB_URI=mongodb://mongo:27017/student-management
  
  mongo:
    image: mongo:latest
    ports:
      - "27017:27017"
```

## Performance Optimization

1. **Enable Gzip Compression**
   ```javascript
   const compression = require('compression');
   app.use(compression());
   ```

2. **Add Caching Headers**
   - CDN caching for static assets
   - Redis for session management

3. **Database Indexing**
   ```javascript
   // Add indexes to frequently queried fields
   studentSchema.index({ mentorId: 1 });
   studentSchema.index({ 'personalInfo.department': 1 });
   ```

4. **API Rate Limiting**
   ```javascript
   const rateLimit = require('express-rate-limit');
   const limiter = rateLimit({
     windowMs: 15 * 60 * 1000,
     max: 100
   });
   app.use(limiter);
   ```

## Monitoring & Logging

### Backend Monitoring
- Use PM2 plus for monitoring
- Implement Winston or Morgan for logging
- Use New Relic or DataDog for APM

### Frontend Monitoring
- Use Sentry for error tracking
- Google Analytics for user behavior
- Lighthouse for performance

## Backup & Recovery

1. **Database Backups**
   - MongoDB Atlas automatic backups (weekly)
   - Enable point-in-time recovery

2. **Code Backups**
   - Use GitHub for version control
   - Regular commits and branches

3. **Environment Variables**
   - Store securely in provider (Heroku, AWS Secrets Manager)
   - Never commit to repository

## Continuous Integration/Deployment

### GitHub Actions Example
```yaml
name: Deploy

on:
  push:
    branches: [main]

jobs:
  deploy:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v2
      - name: Install dependencies
        run: npm install
      - name: Run tests
        run: npm test
      - name: Deploy
        run: npm run deploy
```

---

Choose the deployment option that best fits your requirements and budget!
