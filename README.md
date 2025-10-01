# Educore Backend

A comprehensive Ruby on Rails API backend for a school management system with role-based permissions and authentication.

## Features

- **Authentication & Authorization**: JWT-based authentication with role-based permissions
- **User Management**: Support for Admin, Teacher, Student, and Parent roles
- **Student Management**: Complete student profiles with academic records
- **Teacher Management**: Teacher profiles with course assignments
- **Course Management**: Course creation, enrollment, and management
- **Grade Management**: Grade tracking and GPA calculation
- **Attendance Tracking**: Attendance management with statistics
- **Transcript System**: Academic transcript generation
- **Analytics & Reporting**: Comprehensive analytics and reporting system
- **API Documentation**: RESTful API with JSON responses

## Tech Stack

- **Ruby**: 3.1.0
- **Rails**: 7.0
- **Database**: PostgreSQL
- **Authentication**: Devise + JWT
- **Authorization**: CanCanCan
- **Serialization**: ActiveModel Serializers
- **Pagination**: Kaminari
- **Background Jobs**: Sidekiq
- **API Documentation**: RSwag

## Prerequisites

- Ruby 3.1.0 or higher
- PostgreSQL 12 or higher
- Redis (for background jobs)
- Node.js (for asset compilation)

## Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd educore-backend
   ```

2. **Install dependencies**
   ```bash
   bundle install
   ```

3. **Setup database**
   ```bash
   # Create and setup database
   rails db:create
   rails db:migrate
   rails db:seed
   ```

4. **Configure environment variables**
   ```bash
   cp .env.example .env
   # Edit .env with your configuration
   ```

5. **Start the server**
   ```bash
   rails server
   ```

## API Endpoints

### Authentication
- `POST /api/v1/users/sign_in` - User login
- `POST /api/v1/users/sign_up` - User registration
- `DELETE /api/v1/users/sign_out` - User logout

### Dashboard
- `GET /api/v1/dashboard` - Dashboard overview

### Students
- `GET /api/v1/students` - List students
- `GET /api/v1/students/:id` - Get student details
- `POST /api/v1/students` - Create student
- `PUT /api/v1/students/:id` - Update student
- `DELETE /api/v1/students/:id` - Delete student

### Teachers
- `GET /api/v1/teachers` - List teachers
- `GET /api/v1/teachers/:id` - Get teacher details
- `POST /api/v1/teachers` - Create teacher
- `PUT /api/v1/teachers/:id` - Update teacher
- `DELETE /api/v1/teachers/:id` - Delete teacher

### Courses
- `GET /api/v1/courses` - List courses
- `GET /api/v1/courses/:id` - Get course details
- `POST /api/v1/courses` - Create course
- `PUT /api/v1/courses/:id` - Update course
- `DELETE /api/v1/courses/:id` - Delete course

### Attendance
- `GET /api/v1/attendance` - List attendance records
- `GET /api/v1/attendance/:id` - Get attendance record
- `POST /api/v1/attendance` - Create attendance record
- `PUT /api/v1/attendance/:id` - Update attendance record
- `DELETE /api/v1/attendance/:id` - Delete attendance record
- `POST /api/v1/attendance/bulk_create` - Bulk create attendance
- `GET /api/v1/attendance/statistics` - Get attendance statistics

### Transcripts
- `GET /api/v1/transcripts` - List transcripts
- `GET /api/v1/transcripts/:id` - Get transcript details
- `POST /api/v1/transcripts` - Create transcript
- `PUT /api/v1/transcripts/:id` - Update transcript
- `DELETE /api/v1/transcripts/:id` - Delete transcript
- `GET /api/v1/transcripts/student_transcript` - Get student transcript
- `GET /api/v1/transcripts/academic_progress` - Get academic progress

### Analytics
- `GET /api/v1/analytics/overview` - Analytics overview
- `GET /api/v1/analytics/student_performance` - Student performance analytics
- `GET /api/v1/analytics/attendance_stats` - Attendance statistics

## User Roles & Permissions

### Admin
- Full access to all resources
- Can manage users, students, teachers, courses
- Can view all analytics and reports

### Teacher
- Can manage their own courses
- Can grade students in their courses
- Can mark attendance for their courses
- Can view student performance in their courses

### Student
- Can view their own academic records
- Can view their grades and attendance
- Can view their transcripts

### Parent
- Can view their children's academic records
- Can view their children's grades and attendance
- Can view their children's transcripts

## Database Schema

### Core Models
- **Users**: Authentication and basic user information
- **Students**: Student-specific information and academic records
- **Teachers**: Teacher-specific information and course assignments
- **Subjects**: Academic subjects and departments
- **Courses**: Course information and scheduling
- **Enrollments**: Student-course relationships
- **Grades**: Academic grades and assessments
- **Attendance**: Attendance tracking
- **Transcripts**: Academic transcripts and GPA calculation

### Permission System
- **Permissions**: Resource-action permissions
- **UserPermissions**: User-specific permission assignments

## Development

### Running Tests
```bash
# Run all tests
rspec

# Run specific test file
rspec spec/models/user_spec.rb

# Run with coverage
COVERAGE=true rspec
```

### Code Quality
```bash
# Run RuboCop
bundle exec rubocop

# Run RuboCop with auto-fix
bundle exec rubocop -a
```

### Database Management
```bash
# Create migration
rails generate migration CreateNewTable

# Run migrations
rails db:migrate

# Rollback migration
rails db:rollback

# Reset database
rails db:reset
```

## Deployment

### Production Setup
1. Set up PostgreSQL database
2. Configure environment variables
3. Set up Redis for background jobs
4. Configure email settings
5. Set up SSL certificates
6. Configure reverse proxy (Nginx)

### Environment Variables
- `DATABASE_URL`: PostgreSQL connection string
- `JWT_SECRET`: Secret key for JWT tokens
- `REDIS_URL`: Redis connection string
- `SMTP_*`: Email configuration

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests for your changes
5. Run the test suite
6. Submit a pull request

## License

This project is licensed under the MIT License.

## Support

For support and questions, please contact the development team or create an issue in the repository.