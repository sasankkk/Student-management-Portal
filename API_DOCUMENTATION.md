# API Documentation

Complete API reference for the Student Management System.

## Base URL
```
http://localhost:5000/api
```

## Authentication

All protected endpoints require a JWT token in the Authorization header:
```
Authorization: Bearer <token>
```

---

## Authentication Endpoints

### 1. Register User
**POST** `/auth/register`

Create a new user account.

**Request Body:**
```json
{
  "username": "john_doe",
  "email": "john@example.com",
  "password": "password123",
  "role": "student"
}
```

**Response (201):**
```json
{
  "message": "User registered successfully",
  "token": "eyJhbGc...",
  "user": {
    "id": "507f1f77bcf86cd799439011",
    "username": "john_doe",
    "email": "john@example.com",
    "role": "student"
  }
}
```

**Roles:** `student`, `mentor`, `admin`

---

### 2. Login User
**POST** `/auth/login`

Authenticate user and receive JWT token.

**Request Body:**
```json
{
  "email": "john@example.com",
  "password": "password123"
}
```

**Response (200):**
```json
{
  "message": "Login successful",
  "token": "eyJhbGc...",
  "user": {
    "id": "507f1f77bcf86cd799439011",
    "username": "john_doe",
    "email": "john@example.com",
    "role": "student"
  }
}
```

---

### 3. Get Current User Profile
**GET** `/auth/profile`

Get authenticated user's information.

**Headers:** `Authorization: Bearer <token>`

**Response (200):**
```json
{
  "_id": "507f1f77bcf86cd799439011",
  "username": "john_doe",
  "email": "john@example.com",
  "role": "student",
  "createdAt": "2024-01-27T10:30:00Z"
}
```

---

## Student Endpoints

### 1. Create Student Profile
**POST** `/students`

Create a new student profile.

**Headers:** `Authorization: Bearer <token>`

**Request Body:**
```json
{
  "personalInfo": {
    "name": "John Doe",
    "registrationNo": "CS2020001",
    "age": 20,
    "department": "Computer Science",
    "currentYear": 2,
    "homeAddress": "123 Main Street, City",
    "contactNo": "9876543210"
  },
  "mentorId": null
}
```

**Response (201):**
```json
{
  "message": "Student profile created successfully",
  "student": {
    "_id": "507f1f77bcf86cd799439012",
    "userId": "507f1f77bcf86cd799439011",
    "personalInfo": { ... },
    "academicInfo": {
      "semesterMarks": [],
      "currentCGPA": 0
    }
  }
}
```

---

### 2. Get All Students
**GET** `/students`

Retrieve list of students with optional filters.

**Headers:** `Authorization: Bearer <token>`

**Query Parameters:**
- `mentorId` - Filter by mentor (optional)
- `department` - Filter by department (optional)
- `year` - Filter by year (optional)

**Example:**
```
GET /students?department=Computer Science&year=2
```

**Response (200):**
```json
[
  {
    "_id": "507f1f77bcf86cd799439012",
    "personalInfo": { ... },
    "academicInfo": { ... },
    "evaluation": { ... }
  }
]
```

---

### 3. Get Specific Student
**GET** `/students/:studentId`

Retrieve details of a specific student.

**Headers:** `Authorization: Bearer <token>`

**Response (200):**
```json
{
  "_id": "507f1f77bcf86cd799439012",
  "personalInfo": {
    "name": "John Doe",
    "registrationNo": "CS2020001",
    "department": "Computer Science",
    "currentYear": 2,
    "contactNo": "9876543210"
  },
  "academicInfo": {
    "currentCGPA": 8.5,
    "semesterMarks": [
      {
        "semester": 1,
        "subjects": [...],
        "cgpa": 8.2
      }
    ]
  },
  "evaluation": {
    "overallRating": 4.2,
    "performanceMetrics": {
      "academic": 8.5,
      "technical": 7.8,
      "communication": 8.0
    }
  }
}
```

---

### 4. Update Student Profile
**PUT** `/students/:studentId`

Update student information.

**Headers:** `Authorization: Bearer <token>`

**Request Body:**
```json
{
  "personalInfo": {
    "name": "John Doe Updated",
    "age": 21,
    "homeAddress": "456 New Street, City"
  },
  "personalDetails": {
    "hobbies": ["Reading", "Coding"],
    "strengths": ["Problem Solving", "Leadership"],
    "weaknesses": ["Public Speaking"]
  }
}
```

**Response (200):**
```json
{
  "message": "Student profile updated successfully",
  "student": { ... }
}
```

---

### 5. Add Semester Marks
**POST** `/students/:studentId/marks`

Add or update semester marks for a student.

**Headers:** `Authorization: Bearer <token>`

**Request Body:**
```json
{
  "semester": 1,
  "subjects": [
    {
      "name": "Data Structures",
      "credits": 4,
      "grade": "A",
      "marks": 95
    },
    {
      "name": "Web Development",
      "credits": 3,
      "grade": "A-",
      "marks": 89
    }
  ],
  "cgpa": 8.2,
  "gpa": 8.5
}
```

**Response (200):**
```json
{
  "message": "Semester marks added successfully",
  "student": { ... }
}
```

---

### 6. Delete Student
**DELETE** `/students/:studentId`

Delete student profile (Admin only).

**Headers:** `Authorization: Bearer <token>`

**Response (200):**
```json
{
  "message": "Student and user account deleted successfully"
}
```

---

## Mentor Endpoints

### 1. Create Mentor Profile
**POST** `/mentors`

Create a new mentor profile (Admin only).

**Headers:** `Authorization: Bearer <token>`

**Request Body:**
```json
{
  "personalInfo": {
    "name": "Dr. Jane Smith",
    "email": "jane@college.edu",
    "contactNo": "9876543210",
    "department": "Computer Science"
  },
  "specialization": ["AI", "Machine Learning"],
  "yearsOfExperience": 8
}
```

**Response (201):**
```json
{
  "message": "Mentor profile created successfully",
  "mentor": {
    "_id": "507f1f77bcf86cd799439020",
    "userId": "507f1f77bcf86cd799439019",
    "personalInfo": { ... },
    "evaluationCriteria": {
      "cgpaWeight": 0.4,
      "technicalWeight": 0.3,
      "communicationWeight": 0.3
    }
  }
}
```

---

### 2. Get All Mentors
**GET** `/mentors`

Retrieve list of all mentors.

**Headers:** `Authorization: Bearer <token>`

**Response (200):**
```json
[
  {
    "_id": "507f1f77bcf86cd799439020",
    "personalInfo": {
      "name": "Dr. Jane Smith",
      "department": "Computer Science"
    },
    "studentIds": [
      "507f1f77bcf86cd799439012",
      "507f1f77bcf86cd799439013"
    ]
  }
]
```

---

### 3. Get Mentor Profile
**GET** `/mentors/:mentorId`

Retrieve complete mentor profile with students.

**Headers:** `Authorization: Bearer <token>`

**Response (200):**
```json
{
  "_id": "507f1f77bcf86cd799439020",
  "personalInfo": { ... },
  "studentIds": [
    {
      "_id": "507f1f77bcf86cd799439012",
      "personalInfo": {
        "name": "John Doe",
        "registrationNo": "CS2020001"
      },
      "evaluation": { ... }
    }
  ]
}
```

---

### 4. Assign Student to Mentor
**POST** `/mentors/assign-student`

Assign a student to a mentor.

**Headers:** `Authorization: Bearer <token>`

**Request Body:**
```json
{
  "mentorId": "507f1f77bcf86cd799439020",
  "studentId": "507f1f77bcf86cd799439012"
}
```

**Response (200):**
```json
{
  "message": "Student assigned to mentor successfully"
}
```

---

### 5. Get Mentor's Students
**GET** `/mentors/:mentorId/students`

Get all students assigned to a mentor.

**Headers:** `Authorization: Bearer <token>`

**Response (200):**
```json
[
  {
    "_id": "507f1f77bcf86cd799439012",
    "personalInfo": { ... },
    "academicInfo": { ... },
    "evaluation": { ... }
  }
]
```

---

### 6. Evaluate Student
**POST** `/mentors/:mentorId/evaluate`

Submit evaluation for a student.

**Headers:** `Authorization: Bearer <token>`

**Request Body:**
```json
{
  "studentId": "507f1f77bcf86cd799439012",
  "scores": {
    "cgpa": 8.5,
    "technical": 8.0,
    "communication": 7.8,
    "interpersonal": 8.2
  },
  "comments": "Strong technical skills, needs improvement in presentation."
}
```

**Evaluation Calculation:**
```
Overall Score = (CGPA × 0.4) + (Technical × 0.3) + (Communication × 0.3) + (Interpersonal × 0)
```

**Response (200):**
```json
{
  "message": "Student evaluated successfully",
  "evaluation": {
    "studentId": "507f1f77bcf86cd799439012",
    "overallScore": 8.2,
    "timestamp": "2024-01-27T10:30:00Z"
  }
}
```

---

## Error Responses

### 400 Bad Request
```json
{
  "message": "User already exists"
}
```

### 401 Unauthorized
```json
{
  "message": "Invalid credentials"
}
```

### 403 Forbidden
```json
{
  "message": "Unauthorized"
}
```

### 404 Not Found
```json
{
  "message": "Student not found"
}
```

### 500 Internal Server Error
```json
{
  "message": "Something went wrong",
  "error": "Detailed error message"
}
```

---

## Request/Response Examples

### Example 1: Complete Student Registration Flow

```bash
# 1. Register as student
curl -X POST http://localhost:5000/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "username": "john_doe",
    "email": "john@example.com",
    "password": "password123",
    "role": "student"
  }'

# Response includes token

# 2. Create student profile (using token)
curl -X POST http://localhost:5000/api/students \
  -H "Authorization: Bearer <token>" \
  -H "Content-Type: application/json" \
  -d '{
    "personalInfo": {
      "name": "John Doe",
      "registrationNo": "CS2020001",
      "age": 20,
      "department": "Computer Science",
      "currentYear": 2,
      "homeAddress": "123 Main Street",
      "contactNo": "9876543210"
    }
  }'
```

### Example 2: Mentor Evaluation Flow

```bash
# 1. Get assigned students
curl -X GET http://localhost:5000/api/mentors/mentorId/students \
  -H "Authorization: Bearer <token>"

# 2. Evaluate a student
curl -X POST http://localhost:5000/api/mentors/mentorId/evaluate \
  -H "Authorization: Bearer <token>" \
  -H "Content-Type: application/json" \
  -d '{
    "studentId": "studentId",
    "scores": {
      "cgpa": 8.5,
      "technical": 8.0,
      "communication": 7.8
    },
    "comments": "Good performance"
  }'
```

---

## Rate Limiting & Best Practices

- Tokens expire in 7 days
- Re-login to get a new token
- Store token securely in localStorage
- Always include Authorization header for protected routes
- Use query parameters for filtering (not in request body)

---

## WebHooks & Events (Future)

Future versions may include:
- Email notifications on evaluation completion
- Real-time updates using WebSockets
- Webhook support for external integrations

---

For more information, refer to the main README.md or consult the controller files in the backend.
