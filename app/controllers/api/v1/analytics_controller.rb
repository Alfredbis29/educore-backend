class Api::V1::AnalyticsController < Api::V1::ApplicationController
  def overview
    authorize! :read, :analytics

    overview_data = {
      total_students: Student.count,
      total_teachers: Teacher.count,
      total_courses: Course.count,
      active_enrollments: Enrollment.active.count,
      average_gpa: Grade.average(:points)&.round(2) || 0,
      overall_attendance_rate: calculate_overall_attendance_rate,
      grade_distribution: calculate_grade_distribution,
      attendance_trends: calculate_attendance_trends,
      top_performing_courses: calculate_top_performing_courses,
      recent_activities: get_recent_activities
    }

    render_success(overview_data, 'Analytics overview retrieved successfully')
  end

  def student_performance
    authorize! :read, :analytics

    performance_data = {
      gpa_distribution: calculate_gpa_distribution,
      grade_trends: calculate_grade_trends,
      subject_performance: calculate_subject_performance,
      top_students: get_top_students,
      struggling_students: get_struggling_students,
      performance_by_grade: calculate_performance_by_grade
    }

    render_success(performance_data, 'Student performance analytics retrieved successfully')
  end

  def attendance_stats
    authorize! :read, :analytics

    attendance_data = {
      overall_attendance_rate: calculate_overall_attendance_rate,
      attendance_by_course: calculate_attendance_by_course,
      attendance_by_student: calculate_attendance_by_student,
      attendance_trends: calculate_attendance_trends,
      chronic_absentees: get_chronic_absentees,
      perfect_attendance: get_perfect_attendance_students
    }

    render_success(attendance_data, 'Attendance statistics retrieved successfully')
  end

  private

  def calculate_overall_attendance_rate
    total_attendances = Attendance.count
    return 0.0 if total_attendances.zero?
    
    present_attendances = Attendance.where(present: true).count
    ((present_attendances.to_f / total_attendances) * 100).round(2)
  end

  def calculate_grade_distribution
    grades = Grade.all
    return {} if grades.empty?
    
    {
      'A' => grades.where(letter_grade: 'A').count,
      'B' => grades.where(letter_grade: 'B').count,
      'C' => grades.where(letter_grade: 'C').count,
      'D' => grades.where(letter_grade: 'D').count,
      'F' => grades.where(letter_grade: 'F').count
    }
  end

  def calculate_attendance_trends
    # Get attendance data for the last 12 months
    start_date = 12.months.ago
    end_date = Date.current
    
    monthly_data = (start_date.to_date..end_date.to_date).map do |date|
      month_start = date.beginning_of_month
      month_end = date.end_of_month
      
      month_attendances = Attendance.where(date: month_start..month_end)
      total = month_attendances.count
      present = month_attendances.where(present: true).count
      
      {
        month: date.strftime('%Y-%m'),
        total_attendances: total,
        present_count: present,
        attendance_rate: total.zero? ? 0 : ((present.to_f / total) * 100).round(2)
      }
    end
    
    monthly_data
  end

  def calculate_top_performing_courses
    Course.joins(:grades)
          .group('courses.id, courses.name')
          .average('grades.points')
          .sort_by { |_, avg| -avg }
          .first(5)
          .map { |course_id, avg| { course_id: course_id, average_grade: avg.round(2) } }
  end

  def get_recent_activities
    activities = []
    
    # Recent grades
    activities.concat(Grade.includes(:student, :course).recent.limit(5).map do |grade|
      {
        type: 'grade',
        description: "#{grade.student.full_name} received #{grade.points} in #{grade.course.name}",
        date: grade.created_at,
        student: grade.student.full_name,
        course: grade.course.name
      }
    end)
    
    # Recent enrollments
    activities.concat(Enrollment.includes(:student, :course).recent.limit(5).map do |enrollment|
      {
        type: 'enrollment',
        description: "#{enrollment.student.full_name} enrolled in #{enrollment.course.name}",
        date: enrollment.created_at,
        student: enrollment.student.full_name,
        course: enrollment.course.name
      }
    end)
    
    activities.sort_by { |a| a[:date] }.reverse.first(10)
  end

  def calculate_gpa_distribution
    students = Student.includes(:grades)
    gpa_ranges = {
      '4.0' => 0,
      '3.5-3.9' => 0,
      '3.0-3.4' => 0,
      '2.5-2.9' => 0,
      '2.0-2.4' => 0,
      'Below 2.0' => 0
    }
    
    students.each do |student|
      gpa = student.current_gpa
      case gpa
      when 4.0
        gpa_ranges['4.0'] += 1
      when 3.5..3.9
        gpa_ranges['3.5-3.9'] += 1
      when 3.0..3.4
        gpa_ranges['3.0-3.4'] += 1
      when 2.5..2.9
        gpa_ranges['2.5-2.9'] += 1
      when 2.0..2.4
        gpa_ranges['2.0-2.4'] += 1
      else
        gpa_ranges['Below 2.0'] += 1
      end
    end
    
    gpa_ranges
  end

  def calculate_grade_trends
    # Get grade trends over the last 6 months
    start_date = 6.months.ago
    end_date = Date.current
    
    monthly_grades = Grade.where(created_at: start_date..end_date)
                          .group_by { |g| g.created_at.strftime('%Y-%m') }
    
    monthly_grades.map do |month, grades|
      {
        month: month,
        average_grade: grades.sum(&:points) / grades.size.to_f,
        total_grades: grades.size
      }
    end.sort_by { |m| m[:month] }
  end

  def calculate_subject_performance
    Subject.joins(courses: :grades)
           .group('subjects.id, subjects.name')
           .average('grades.points')
           .sort_by { |_, avg| -avg }
           .map { |subject_id, avg| { subject_id: subject_id, average_grade: avg.round(2) } }
  end

  def get_top_students
    Student.joins(:grades)
           .group('students.id, students.student_id')
           .average('grades.points')
           .sort_by { |_, avg| -avg }
           .first(10)
           .map { |student_id, avg| { student_id: student_id, average_grade: avg.round(2) } }
  end

  def get_struggling_students
    Student.joins(:grades)
           .group('students.id, students.student_id')
           .average('grades.points')
           .select { |_, avg| avg < 60 }
           .sort_by { |_, avg| avg }
           .first(10)
           .map { |student_id, avg| { student_id: student_id, average_grade: avg.round(2) } }
  end

  def calculate_performance_by_grade
    Student.group(:grade)
           .joins(:grades)
           .group('students.grade')
           .average('grades.points')
           .map { |grade, avg| { grade: grade, average_grade: avg.round(2) } }
  end

  def calculate_attendance_by_course
    Course.joins(:attendances)
          .group('courses.id, courses.name')
          .group('attendances.present')
          .count
          .group_by { |(course_id, course_name, present), count| [course_id, course_name] }
          .map do |(course_id, course_name), attendance_data|
      present_count = attendance_data.find { |(_, _, present), _| present }&.last || 0
      total_count = attendance_data.sum(&:last)
      attendance_rate = total_count.zero? ? 0 : ((present_count.to_f / total_count) * 100).round(2)
      
      {
        course_id: course_id,
        course_name: course_name,
        attendance_rate: attendance_rate
      }
    end
  end

  def calculate_attendance_by_student
    Student.joins(:attendances)
           .group('students.id, students.student_id')
           .group('attendances.present')
           .count
           .group_by { |(student_id, student_student_id, present), count| [student_id, student_student_id] }
           .map do |(student_id, student_student_id), attendance_data|
      present_count = attendance_data.find { |(_, _, present), _| present }&.last || 0
      total_count = attendance_data.sum(&:last)
      attendance_rate = total_count.zero? ? 0 : ((present_count.to_f / total_count) * 100).round(2)
      
      {
        student_id: student_id,
        student_student_id: student_student_id,
        attendance_rate: attendance_rate
      }
    end
  end

  def get_chronic_absentees
    Student.joins(:attendances)
           .group('students.id, students.student_id')
           .group('attendances.present')
           .count
           .group_by { |(student_id, student_student_id, present), count| [student_id, student_student_id] }
           .select do |_, attendance_data|
      present_count = attendance_data.find { |(_, _, present), _| present }&.last || 0
      total_count = attendance_data.sum(&:last)
      attendance_rate = total_count.zero? ? 0 : ((present_count.to_f / total_count) * 100).round(2)
      attendance_rate < 70 # Less than 70% attendance
    end
           .map { |(student_id, student_student_id), _| { student_id: student_id, student_student_id: student_student_id } }
  end

  def get_perfect_attendance_students
    Student.joins(:attendances)
           .group('students.id, students.student_id')
           .group('attendances.present')
           .count
           .group_by { |(student_id, student_student_id, present), count| [student_id, student_student_id] }
           .select do |_, attendance_data|
      present_count = attendance_data.find { |(_, _, present), _| present }&.last || 0
      total_count = attendance_data.sum(&:last)
      attendance_rate = total_count.zero? ? 0 : ((present_count.to_f / total_count) * 100).round(2)
      attendance_rate == 100 # Perfect attendance
    end
           .map { |(student_id, student_student_id), _| { student_id: student_id, student_student_id: student_student_id } }
  end
end
