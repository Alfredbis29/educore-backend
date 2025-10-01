class Api::V1::DashboardController < Api::V1::ApplicationController
  def index
    authorize! :read, :dashboard

    dashboard_data = {
      overview: overview_stats,
      recent_activities: recent_activities,
      upcoming_events: upcoming_events,
      quick_stats: quick_stats
    }

    render_success(dashboard_data, 'Dashboard data retrieved successfully')
  end

  private

  def overview_stats
    case current_user.role
    when 'admin'
      admin_overview
    when 'teacher'
      teacher_overview
    when 'student'
      student_overview
    when 'parent'
      parent_overview
    else
      {}
    end
  end

  def admin_overview
    {
      total_students: Student.count,
      total_teachers: Teacher.count,
      total_courses: Course.count,
      total_subjects: Subject.count,
      active_enrollments: Enrollment.active.count,
      average_gpa: Grade.average(:points)&.round(2) || 0,
      attendance_rate: Attendance.attendance_rate_for_course(Course.first&.id) || 0
    }
  end

  def teacher_overview
    teacher = current_user.teacher_profile
    return {} unless teacher

    {
      my_courses: teacher.courses.count,
      my_students: teacher.total_students,
      average_grade: teacher.courses.joins(:grades).average('grades.points')&.round(2) || 0,
      attendance_rate: teacher.courses.joins(:attendances).where(attendances: { present: true }).count.to_f / teacher.courses.joins(:attendances).count * 100 || 0
    }
  end

  def student_overview
    student = current_user.student_profile
    return {} unless student

    {
      my_courses: student.courses.count,
      current_gpa: student.current_gpa,
      attendance_rate: student.attendance_percentage,
      recent_grades: student.recent_grades(5).map { |g| { course: g.course.name, grade: g.points, letter: g.letter_grade } }
    }
  end

  def parent_overview
    # Parent can view their children's data
    {
      children_count: 0, # This would need to be implemented based on parent-child relationships
      children_gpa: 0,
      children_attendance: 0
    }
  end

  def recent_activities
    case current_user.role
    when 'admin'
      []
    when 'teacher'
      teacher_activities
    when 'student'
      student_activities
    else
      []
    end
  end

  def teacher_activities
    teacher = current_user.teacher_profile
    return [] unless teacher

    activities = []
    activities.concat(teacher.grades.recent.limit(5).map { |g| { type: 'grade', description: "Graded #{g.student.full_name} in #{g.course.name}", date: g.created_at } })
    activities.concat(teacher.attendances.recent.limit(5).map { |a| { type: 'attendance', description: "Marked attendance for #{a.student.full_name}", date: a.created_at } })
    activities.sort_by { |a| a[:date] }.reverse.first(10)
  end

  def student_activities
    student = current_user.student_profile
    return [] unless student

    activities = []
    activities.concat(student.grades.recent.limit(5).map { |g| { type: 'grade', description: "Received grade #{g.points} in #{g.course.name}", date: g.created_at } })
    activities.concat(student.attendances.recent.limit(5).map { |a| { type: 'attendance', description: a.present? ? 'Attended class' : 'Missed class', date: a.date } })
    activities.sort_by { |a| a[:date] }.reverse.first(10)
  end

  def upcoming_events
    # This would typically come from an events or calendar system
    []
  end

  def quick_stats
    case current_user.role
    when 'admin'
      {
        pending_approvals: 0,
        system_alerts: 0,
        maintenance_mode: false
      }
    when 'teacher'
      {
        pending_grades: current_user.teacher_profile&.grades&.where(created_at: 1.week.ago..Time.current)&.count || 0,
        upcoming_classes: 0
      }
    when 'student'
      {
        upcoming_exams: 0,
        pending_assignments: 0
      }
    else
      {}
    end
  end
end
