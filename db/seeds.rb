# Create permissions
Permission.create_default_permissions

# Create admin user
admin_user = User.create!(
  email: 'admin@educore.com',
  password: 'password123',
  password_confirmation: 'password123',
  first_name: 'Admin',
  last_name: 'User',
  role: 'admin'
)

# Create sample subjects
subjects = [
  { name: 'Mathematics', code: 'MATH101', description: 'Basic Mathematics', department: 'Mathematics' },
  { name: 'English Literature', code: 'ENG101', description: 'Introduction to English Literature', department: 'English' },
  { name: 'Physics', code: 'PHY101', description: 'Basic Physics', department: 'Science' },
  { name: 'History', code: 'HIST101', description: 'World History', department: 'Social Studies' },
  { name: 'Computer Science', code: 'CS101', description: 'Introduction to Computer Science', department: 'Computer Science' }
]

subjects.each do |subject_data|
  Subject.create!(subject_data)
end

# Create sample teachers
teachers_data = [
  {
    user: { email: 'john.doe@educore.com', password: 'password123', first_name: 'John', last_name: 'Doe' },
    teacher: { employee_id: 'T001', department: 'Mathematics', phone: '123-456-7890', address: '123 Teacher St' }
  },
  {
    user: { email: 'jane.smith@educore.com', password: 'password123', first_name: 'Jane', last_name: 'Smith' },
    teacher: { employee_id: 'T002', department: 'English', phone: '123-456-7891', address: '456 Teacher Ave' }
  },
  {
    user: { email: 'mike.johnson@educore.com', password: 'password123', first_name: 'Mike', last_name: 'Johnson' },
    teacher: { employee_id: 'T003', department: 'Science', phone: '123-456-7892', address: '789 Teacher Blvd' }
  }
]

teachers_data.each do |data|
  user = User.create!(data[:user].merge(role: 'teacher'))
  user.create_teacher_profile!(data[:teacher])
end

# Create sample students
students_data = [
  {
    user: { email: 'alice.student@educore.com', password: 'password123', first_name: 'Alice', last_name: 'Student' },
    student: { student_id: 'S001', date_of_birth: Date.new(2005, 1, 15), phone: '123-456-7893', address: '123 Student St', grade: '10th' }
  },
  {
    user: { email: 'bob.student@educore.com', password: 'password123', first_name: 'Bob', last_name: 'Student' },
    student: { student_id: 'S002', date_of_birth: Date.new(2005, 3, 20), phone: '123-456-7894', address: '456 Student Ave', grade: '10th' }
  },
  {
    user: { email: 'carol.student@educore.com', password: 'password123', first_name: 'Carol', last_name: 'Student' },
    student: { student_id: 'S003', date_of_birth: Date.new(2005, 5, 10), phone: '123-456-7895', address: '789 Student Blvd', grade: '11th' }
  }
]

students_data.each do |data|
  user = User.create!(data[:user].merge(role: 'student'))
  user.create_student_profile!(data[:student])
end

# Create sample courses
courses_data = [
  {
    name: 'Algebra I',
    code: 'MATH101-001',
    description: 'Introduction to Algebra',
    credits: 3,
    semester: 'Fall',
    academic_year: '2024',
    teacher_id: Teacher.first.id,
    subject_id: Subject.find_by(code: 'MATH101').id,
    schedule: 'MWF 9:00-10:00',
    room: 'Room 101'
  },
  {
    name: 'English Composition',
    code: 'ENG101-001',
    description: 'Basic English Writing',
    credits: 3,
    semester: 'Fall',
    academic_year: '2024',
    teacher_id: Teacher.second.id,
    subject_id: Subject.find_by(code: 'ENG101').id,
    schedule: 'TTH 10:00-11:30',
    room: 'Room 102'
  },
  {
    name: 'Physics I',
    code: 'PHY101-001',
    description: 'Basic Physics Concepts',
    credits: 4,
    semester: 'Fall',
    academic_year: '2024',
    teacher_id: Teacher.third.id,
    subject_id: Subject.find_by(code: 'PHY101').id,
    schedule: 'MWF 11:00-12:00',
    room: 'Lab 201'
  }
]

courses_data.each do |course_data|
  Course.create!(course_data)
end

# Create enrollments
students = Student.all
courses = Course.all

students.each do |student|
  courses.each do |course|
    Enrollment.create!(
      student: student,
      course: course,
      enrollment_date: Date.current,
      status: 'active'
    )
  end
end

# Create sample grades
students.each do |student|
  courses.each do |course|
    teacher = course.teacher
    
    # Create 3-5 grades per student per course
    (3..5).to_a.sample.times do |i|
      points = rand(60..100)
      Grade.create!(
        student: student,
        course: course,
        teacher: teacher,
        points: points,
        assignment_name: "Assignment #{i + 1}",
        comments: "Good work!"
      )
    end
  end
end

# Create sample attendance records
students.each do |student|
  courses.each do |course|
    teacher = course.teacher
    
    # Create attendance for the last 30 days
    30.times do |i|
      date = i.days.ago
      next if date.saturday? || date.sunday?
      
      Attendance.create!(
        student: student,
        course: course,
        teacher: teacher,
        date: date,
        present: rand > 0.1 # 90% attendance rate
      )
    end
  end
end

# Create sample transcripts
students.each do |student|
  courses.each do |course|
    # Calculate GPA based on grades
    grades = Grade.where(student: student, course: course)
    if grades.any?
      average_points = grades.average(:points)
      gpa = (average_points / 25.0).round(2) # Convert to 4.0 scale
      
      Transcript.create!(
        student: student,
        course: course,
        semester: 'Fall',
        academic_year: '2024',
        gpa: gpa,
        credits_earned: course.credits,
        grade_points: gpa * course.credits,
        quality_points: average_points * course.credits / 25.0
      )
    end
  end
end

puts "Seed data created successfully!"
puts "Admin user: admin@educore.com / password123"
puts "Teacher users: john.doe@educore.com, jane.smith@educore.com, mike.johnson@educore.com / password123"
puts "Student users: alice.student@educore.com, bob.student@educore.com, carol.student@educore.com / password123"
