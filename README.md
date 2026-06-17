# Student Management System - Complete Web Application

A comprehensive full-stack web application designed to manage student information, track academic performance, and facilitate mentor-student evaluation and feedback.

## 🎯 Features

### Student Management
- **Complete Student Profiles**: Store name, registration number, department, age, current year, home address, contact number
- **Academic Records**: Track semester marks, subjects, grades, and CGPA across all semesters
- **Personal Details**: Record hobbies, friends in class, journey time, weaknesses, and strengths
- **Performance Tracking**: Monitor academic performance and evaluation ratings

### Mentor Management
- **Student Assignment**: Assign mentors to students
- **Performance Evaluation**: Evaluate students based on:
  - CGPA (Academic Performance)
  - Technical Expertise
  - Communication Skills
  - Interpersonal Skills
- **Weighted Scoring**: Customizable evaluation criteria with configurable weights
- **Feedback System**: Provide detailed comments on student performance

### Authentication & Authorization
- User registration with role selection (Student, Mentor, Admin)
- Secure JWT token-based authentication
- Role-based access control
- Protected API endpoints

### Dashboard Features
- **Student Dashboard**: View profile, academic data, evaluation feedback, and growth metrics
- **Mentor Dashboard**: Manage assigned students and conduct evaluations
- **Admin Dashboard**: System management and configuration

## 📁 Project Structure

```
student-management/
├── backend/
│   ├── src/
│   │   ├── models/
│   │   │   ├── User.js          # User authentication model
│   │   │   ├── Student.js       # Student profile model
│   │   │   └── Mentor.js        # Mentor model
│   │   ├── routes/
│   │   │   ├── authRoutes.js
│   │   │   ├── studentRoutes.js
│   │   │   └── mentorRoutes.js
│   │   ├── controllers/
│   │   │   ├── authController.js
│   │   │   ├── studentController.js
│   │   │   └── mentorController.js
│   │   ├── middleware/
│   │   │   └── auth.js           # JWT authentication middleware
│   │   ├── config/
│   │   │   └── database.js       # MongoDB connection
│   │   └── server.js
│   ├── package.json
│   ├── .env
│   └── README.md
│
├── frontend/
│   ├── src/
│   │   ├── components/
│   │   │   ├── Navbar.js
│   │   │   ├── PrivateRoute.js
│   │   │   └── Navbar.css
│   │   ├── pages/
│   │   │   ├── Home.js
│   │   │   ├── Login.js
│   │   │   ├── Register.js
│   │   │   ├── StudentDashboard.js
│   │   │   ├── MentorDashboard.js
│   │   │   └── *.css
│   │   ├── services/
│   │   │   └── api.js            # API service with axios
│   │   ├── context/
│   │   │   └── AuthContext.js   # Auth context provider
│   │   ├── styles/
│   │   │   └── global.css
│   │   ├── App.js
│   │   └── index.js
│   ├── public/
│   │   └── index.html
│   ├── package.json
│   ├── .env
│   └── README.md
│
└── README.md (this file)
```

## 🛠️ Technology Stack

### Backend
- **Runtime**: Node.js
- **Framework**: Express.js
- **Database**: MongoDB
- **Authentication**: JWT (JSON Web Tokens)
- **Password Hashing**: bcryptjs
- **Validation**: express-validator

### Frontend
- **Library**: React 18
- **Routing**: React Router v6
- **HTTP Client**: Axios
- **Styling**: CSS3
- **State Management**: React Context API

## 📋 Prerequisites

- Node.js (v14 or higher)
- MongoDB (local or cloud instance)
- npm or yarn package manager

## 🚀 Getting Started

### 1. MongoDB Setup

#### Option A: Local MongoDB
```bash
# Install MongoDB Community Edition
# On Windows: Download from https://www.mongodb.com/try/download/community
# On Mac: brew install mongodb-community
# On Linux: Follow official MongoDB installation guide

# Start MongoDB service
mongod
```

#### Option B: MongoDB Atlas (Cloud)
1. Go to https://www.mongodb.com/cloud/atlas
2. Create a free account
3. Create a cluster
4. Get connection string
5. Use it in backend `.env` file

### 2. Backend Setup

```bash
cd backend
npm install

# Configure .env file
# PORT=5000
# MONGODB_URI=mongodb://localhost:27017/student-management
# JWT_SECRET=your_jwt_secret_key_here_change_in_production
# NODE_ENV=development

# Run development server
npm run dev
```

Server will start at `http://localhost:5000`

### 3. Frontend Setup

```bash
cd frontend
npm install

# Configure .env file
# REACT_APP_API_URL=http://localhost:5000/api

# Start React development server
npm start
```

Application will open at `http://localhost:3000`

## 📚 API Endpoints

### Authentication
```
POST   /api/auth/register          - Register new user
POST   /api/auth/login             - Login user
GET    /api/auth/profile           - Get current user profile (auth required)
```

### Students
```
POST   /api/students               - Create student profile
GET    /api/students               - Get all students (with filters)
GET    /api/students/:studentId    - Get specific student
PUT    /api/students/:studentId    - Update student profile
POST   /api/students/:studentId/marks - Add semester marks
DELETE /api/students/:studentId    - Delete student (admin only)
```

### Mentors
```
POST   /api/mentors                - Create mentor profile (admin)
GET    /api/mentors                - Get all mentors
GET    /api/mentors/:mentorId      - Get mentor profile
POST   /api/mentors/assign-student - Assign student to mentor
GET    /api/mentors/:mentorId/students - Get mentor's students
POST   /api/mentors/:mentorId/evaluate - Evaluate student
```

## 🔐 User Roles

### Student
- View personal and academic profile
- Track performance metrics
- View mentor evaluations
- Cannot modify own evaluation scores

### Mentor
- Manage assigned students
- Conduct performance evaluations
- View student profiles
- Provide feedback

### Admin
- Manage all users
- Create mentor profiles
- Assign students to mentors
- System configuration

## 💾 Database Schema

### User Model
```javascript
{
  username: String,
  email: String,
  password: String (hashed),
  role: 'admin' | 'mentor' | 'student',
  createdAt: Date
}
```

### Student Model
```javascript
{
  userId: ObjectId,
  mentorId: ObjectId,
  personalInfo: {
    name, registrationNo, age, department, currentYear,
    homeAddress, contactNo
  },
  academicInfo: {
    semesterMarks: [{ semester, subjects, cgpa, gpa }],
    currentCGPA, technicalExpertise, communicationSkills
  },
  extracurricular: {
    hobbies, friendsInClass, clubs, achievements
  },
  personalDetails: {
    timeForJourney, weaknesses, strengths, learningStyle, careerGoal
  },
  evaluation: {
    overallRating, performanceMetrics, lastEvaluationDate, mentorComments
  }
}
```

### Mentor Model
```javascript
{
  userId: ObjectId,
  personalInfo: {
    name, email, contactNo, department, specialization, yearsOfExperience
  },
  studentIds: [ObjectId],
  evaluationCriteria: {
    cgpaWeight: 0.4,
    technicalWeight: 0.3,
    communicationWeight: 0.3
  },
  evaluationHistory: [{
    studentId, evaluationDate, scores, comments
  }]
}
```

## 🔄 User Flow

### Registration & Login
1. User registers with email, username, password, and role
2. Password is hashed using bcryptjs
3. User receives JWT token
4. Token stored in localStorage for persistent login

### Student Workflow
1. Student logs in
2. System retrieves student profile from database
3. Student can view/edit personal information
4. Student sees mentor evaluations
5. Student tracks performance metrics

### Mentor Workflow
1. Mentor logs in
2. System retrieves assigned students
3. Mentor selects a student to evaluate
4. Mentor enters evaluation scores (0-10 scale)
5. System calculates overall score using weighted criteria
6. Evaluation saved to database

## 🧪 Testing the Application

### Test User Accounts

Create test accounts through registration page:
- **Student**: username: `student1`, email: `student1@test.com`, password: `test123`
- **Mentor**: username: `mentor1`, email: `mentor1@test.com`, password: `test123`
- **Admin**: username: `admin1`, email: `admin1@test.com`, password: `test123`

### Sample Data Flow
1. Register as admin, then mentor, then student
2. Admin assigns mentor to student
3. Mentor evaluates student
4. Student views evaluation on dashboard

## 📝 Features to Extend

Future enhancements can include:
- File upload for documents (certificates, portfolios)
- Email notifications for evaluations
- Performance analytics and charts
- Batch student import
- Attendance tracking
- Course management
- Study group formation
- Real-time notifications
- Mobile app (React Native)
- Advanced reporting and analytics

## 🔒 Security Features

- Password hashing with bcryptjs (10 salt rounds)
- JWT token-based authentication
- Role-based access control (RBAC)
- Protected API endpoints
- CORS configuration
- Input validation

## 🐛 Troubleshooting

### MongoDB Connection Error
- Ensure MongoDB is running
- Check connection string in `.env`
- Verify network connectivity

### CORS Issues
- Backend `.env` should allow frontend origin
- Check frontend API URL in `.env`

### Token Expiration
- Tokens expire in 7 days
- User automatically logged out after expiration
- Login again to get new token

## 📞 Support

For issues or questions, please refer to:
- Backend README: `backend/README.md`
- Frontend README: `frontend/README.md`
- API Documentation: Review controller files for detailed endpoint information

## 📄 License

This project is created for educational purposes.

---

**Happy Learning! Build and scale this system to support your institution's student management needs.** 🎓
