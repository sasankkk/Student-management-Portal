# System Architecture & Data Flow

## Application Architecture

```
┌─────────────────────────────────────────────────────────────────┐
│                     STUDENT MANAGEMENT SYSTEM                    │
└─────────────────────────────────────────────────────────────────┘

┌──────────────────────────────┐         ┌─────────────────────────┐
│      FRONTEND (React)         │         │  BACKEND (Node.js/API)  │
├──────────────────────────────┤         ├─────────────────────────┤
│                              │         │                         │
│  ┌────────────────────────┐  │         │  ┌───────────────────┐  │
│  │  Login/Register Page   │  │         │  │  Auth Routes      │  │
│  │  ─ Email/Password      │  │◄───────┤  │  ─ /register      │  │
│  │  ─ Role Selection      │  │         │  │  ─ /login        │  │
│  └────────────────────────┘  │         │  │  ─ /profile      │  │
│         │                     │         │  └───────────────────┘  │
│         │ JWT Token          │         │         │                │
│         ▼                     │         │  ┌───────────────────┐  │
│  ┌────────────────────────┐  │         │  │ Student Routes    │  │
│  │   Student Dashboard    │  │         │  │ ─ /students       │  │
│  │  ─ Profile View/Edit   │  │◄───────┤  │ ─ /marks          │  │
│  │  ─ CGPA Display        │  │         │  │ ─ /evaluate       │  │
│  │  ─ Evaluations        │  │         │  └───────────────────┘  │
│  └────────────────────────┘  │         │         │                │
│         │                     │         │  ┌───────────────────┐  │
│         │                     │         │  │ Mentor Routes     │  │
│         ▼                     │         │  │ ─ /mentors        │  │
│  ┌────────────────────────┐  │         │  │ ─ /students       │  │
│  │  Mentor Dashboard      │  │         │  │ ─ /evaluate       │  │
│  │  ─ Students List       │  │◄───────┤  │ ─ /assign         │  │
│  │  ─ Evaluation Form     │  │         │  └───────────────────┘  │
│  │  ─ Scoring System      │  │         │         │                │
│  └────────────────────────┘  │         │  ┌───────────────────┐  │
│                              │         │  │ Controllers       │  │
│  ┌────────────────────────┐  │         │  │ ─ authController  │  │
│  │   Components           │  │         │  │ ─ studentCtrl    │  │
│  │  ─ Navbar             │  │         │  │ ─ mentorCtrl     │  │
│  │  ─ PrivateRoute       │  │         │  └───────────────────┘  │
│  └────────────────────────┘  │         │         │                │
│                              │         │  ┌───────────────────┐  │
│  ┌────────────────────────┐  │         │  │ Middleware        │  │
│  │   Services            │  │         │  │ ─ authMiddleware  │  │
│  │  ─ api.js (Axios)    │  │         │  │ ─ roleMiddleware  │  │
│  └────────────────────────┘  │         │  └───────────────────┘  │
│                              │         │                         │
│  ┌────────────────────────┐  │         │  ┌───────────────────┐  │
│  │   Context              │  │         │  │ Models            │  │
│  │  ─ AuthContext        │  │         │  │ ─ User Schema     │  │
│  └────────────────────────┘  │         │  │ ─ Student Schema  │  │
│                              │         │  │ ─ Mentor Schema   │  │
│  HTTP: localhost:3000        │         │  └───────────────────┘  │
└──────────────────────────────┘         └─────────────────────────┘
         │                                         │
         │                HTTP/REST               │
         └─────────────────────────────────────────┘
                   (localhost:5000)

                         │
                         │ Mongoose ODM
                         ▼
         ┌───────────────────────────────────┐
         │    MongoDB Database               │
         ├───────────────────────────────────┤
         │  Collections:                     │
         │  ├─ users                         │
         │  ├─ students                      │
         │  └─ mentors                       │
         └───────────────────────────────────┘
```

---

## Data Flow Diagram

### Student Registration Flow
```
User Registration Page
    │
    ├─ Input: username, email, password, role
    │
    ▼
Frontend Form Submission
    │
    ├─ POST /api/auth/register
    │
    ▼
Backend Auth Controller
    │
    ├─ Validate input
    ├─ Hash password (bcryptjs)
    ├─ Create User document
    │
    ▼
MongoDB User Collection
    │
    ├─ Save user record
    │
    ▼
Backend Response
    │
    ├─ Generate JWT token
    ├─ Return token + user data
    │
    ▼
Frontend Auth Context
    │
    ├─ Store token in localStorage
    ├─ Update user state
    ├─ Redirect to dashboard
    │
    ▼
User Dashboard (protected route)
```

### Student Profile Creation Flow
```
Student Dashboard
    │
    ├─ Fill personal info form
    │  └─ name, registration no, department, etc.
    │
    ▼
POST /api/students
    │
    ├─ Authentication check (JWT)
    ├─ Authorization check (role)
    │
    ▼
Student Controller
    │
    ├─ Validate request
    ├─ Create Student document
    ├─ Link to User account
    │
    ▼
MongoDB
    │
    ├─ Save Student record
    │
    ▼
Response to Frontend
    │
    ├─ Update UI with success message
    ├─ Store student data in state
    │
    ▼
Profile View Page
```

### Mentor Evaluation Flow
```
Mentor Dashboard
    │
    ├─ View list of assigned students
    │
    ▼
Select Student to Evaluate
    │
    ├─ Click on student
    ├─ Load student details
    │
    ▼
Evaluation Form
    │
    ├─ Input: CGPA score (0-10)
    ├─ Input: Technical score (0-10)
    ├─ Input: Communication score (0-10)
    ├─ Input: Interpersonal score (0-10)
    ├─ Input: Comments/Feedback
    │
    ▼
POST /api/mentors/:mentorId/evaluate
    │
    ├─ Authentication check
    ├─ Authorization check (mentor only)
    │
    ▼
Mentor Controller
    │
    ├─ Retrieve mentor & student
    ├─ Calculate overall score using weights:
    │  Overall = (CGPA×0.4) + (Tech×0.3) + (Comm×0.3)
    │
    ├─ Add evaluation to mentor history
    ├─ Update student evaluation record
    │
    ▼
MongoDB
    │
    ├─ Save evaluation history
    ├─ Update student evaluation data
    │
    ▼
Response to Frontend
    │
    ├─ Show success message
    ├─ Clear form
    ├─ Update student list UI
    │
    ▼
Student Profile Updated
    │
    ├─ Overall Rating: 8.2/5.0
    ├─ Last Evaluation Date: [timestamp]
    ├─ Mentor Comments: [feedback]
```

---

## Authentication Flow

```
┌─────────────────────────────────────────────────────────────┐
│                   JWT Authentication Flow                   │
└─────────────────────────────────────────────────────────────┘

1. LOGIN
   ┌──────────────┐
   │ POST /login  │
   │ email, pswd  │
   └────────┬─────┘
            │
            ▼
   ┌────────────────────────┐
   │ Backend Auth Controller │
   │ - Find user            │
   │ - Compare password     │
   │ - Generate JWT token   │
   └────────┬───────────────┘
            │
            ▼
   ┌─────────────────────────────┐
   │ Response + JWT Token        │
   │ {token: "eyJhbGc..."}       │
   └────────┬────────────────────┘
            │
            ▼
   ┌─────────────────────────────┐
   │ Frontend (localStorage)     │
   │ localStorage['token'] = ... │
   └─────────────────────────────┘


2. SUBSEQUENT REQUESTS
   ┌──────────────────────────┐
   │ Frontend API Request     │
   │ GET /students            │
   │ Headers:                 │
   │  Authorization:          │
   │   "Bearer <token>"       │
   └────────┬─────────────────┘
            │
            ▼
   ┌────────────────────────────┐
   │ Backend Auth Middleware    │
   │ - Extract token            │
   │ - Verify JWT signature     │
   │ - Check expiration         │
   │ - Verify role (if needed)  │
   └────────┬───────────────────┘
            │
      ┌─────┴──────┐
      │             │
   Valid          Invalid
      │             │
      ▼             ▼
   Process    Return 401/403
   Request    Unauthorized
```

---

## Database Schema Relationships

```
┌─────────────────────┐
│      Users          │
├─────────────────────┤
│ _id (PK)            │
│ username            │
│ email               │
│ password (hashed)   │
│ role                │
│ createdAt           │
└──────────┬──────────┘
           │
           │ 1:1 or 1:many
           │
    ┌──────┴──────┐
    │             │
    ▼             ▼
┌──────────────┐ ┌──────────────┐
│   Students   │ │   Mentors    │
├──────────────┤ ├──────────────┤
│ _id (PK)     │ │ _id (PK)     │
│ userId (FK)  │ │ userId (FK)  │
│ mentorId(FK) │ │ studentIds[] │
│ personalInfo │ │ personalInfo │
│ academicInfo │ │ evalHistory[]│
│ evaluation   │ │ evalCriteria │
│ createdAt    │ │ createdAt    │
└──────────────┘ └──────────────┘
    △                △
    │                │
    │ Many-to-One    │ One-to-Many
    └────────────────┘
```

---

## Component Hierarchy

```
App
├── Navbar
│   ├── Logo
│   ├── Navigation Links
│   └── User Menu
│
├── Routes
│   ├── Public Routes
│   │   ├── / (Home)
│   │   ├── /login (Login)
│   │   └── /register (Register)
│   │
│   └── Protected Routes
│       ├── /student (StudentDashboard)
│       │   ├── Profile Card
│       │   ├── Stats Card
│       │   ├── Skills Card
│       │   └── Strengths/Weaknesses Card
│       │
│       └── /mentor (MentorDashboard)
│           ├── Students List
│           └── Evaluation Form
│
└── AuthContext (Provider)
    └── { user, token, login, logout, register }
```

---

## API Endpoint Hierarchy

```
/api
├── /auth
│   ├── POST /register
│   ├── POST /login
│   └── GET /profile [protected]
│
├── /students [all protected]
│   ├── POST / (create)
│   ├── GET / (list with filters)
│   ├── GET /:studentId (get one)
│   ├── PUT /:studentId (update)
│   ├── POST /:studentId/marks (add semester marks)
│   └── DELETE /:studentId [admin only]
│
└── /mentors [all protected]
    ├── POST / (create) [admin only]
    ├── GET / (list all)
    ├── GET /:mentorId (get one)
    ├── POST /assign-student
    ├── GET /:mentorId/students
    └── POST /:mentorId/evaluate [mentor only]
```

---

## State Management Flow

```
┌────────────────────────────────────────────┐
│         React Context (AuthContext)        │
├────────────────────────────────────────────┤
│                                            │
│  ┌────────────────┐                       │
│  │ State:         │                       │
│  │ • user         │                       │
│  │ • token        │                       │
│  │ • loading      │                       │
│  └────────────────┘                       │
│                                            │
│  ┌────────────────┐                       │
│  │ Methods:       │                       │
│  │ • login()      │                       │
│  │ • register()   │                       │
│  │ • logout()     │                       │
│  └────────────────┘                       │
│                                            │
└────────────────────────────────────────────┘
           △         △         △
           │         │         │
    Consumed by all components through useContext()
           │         │         │
    ┌──────┴─────┬───┴────┬────┴──────┐
    │            │        │           │
    ▼            ▼        ▼           ▼
 Navbar      Login    Dashboard    PrivateRoute
```

---

## Deployment Architecture (Production)

```
                    ┌─────────────────────┐
                    │   Domain Name       │
                    │  example.com        │
                    └──────────┬──────────┘
                               │
                    ┌──────────▼──────────┐
                    │  CloudFront (CDN)   │
                    │  (Frontend Cache)   │
                    └──────────┬──────────┘
                               │
              ┌────────────────┼────────────────┐
              │                │                │
              ▼                ▼                ▼
    ┌──────────────────┐  ┌────────────┐  ┌─────────────┐
    │  S3 Bucket       │  │  API Load  │  │  API Load   │
    │ (React Build)    │  │ Balancer 1 │  │ Balancer 2  │
    └──────────────────┘  └────────┬───┘  └──────┬──────┘
                                   │             │
                          ┌────────▼─────┬──────▼─────┐
                          │              │            │
                          ▼              ▼            ▼
                      ┌────────┐   ┌────────┐   ┌────────┐
                      │  EC2   │   │  EC2   │   │  EC2   │
                      │Instance│   │Instance│   │Instance│
                      │  (API) │   │  (API) │   │  (API) │
                      └────────┘   └────────┘   └────────┘
                               │
                    ┌──────────▼──────────┐
                    │ MongoDB Atlas Cloud │
                    │   (Database)        │
                    └─────────────────────┘
```

---

This architecture provides:
- **Scalability**: Horizontal scaling of API servers
- **Reliability**: Load balancing and backup instances
- **Performance**: CDN for static assets, database indexing
- **Security**: SSL/TLS encryption, JWT authentication
- **Availability**: Multiple instances, automatic failover

---

**All components work together to create a robust, scalable student management system!**
