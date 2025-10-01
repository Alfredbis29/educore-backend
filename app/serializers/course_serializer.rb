class CourseSerializer < ActiveModel::Serializer
  attributes :id, :name, :code, :description, :credits, :semester, :academic_year, :schedule, :room, :max_students, :active, :created_at, :updated_at

  belongs_to :teacher, serializer: TeacherSerializer
  belongs_to :subject, serializer: SubjectSerializer
  
  def enrollment_count
    object.enrollment_count
  end

  def average_grade
    object.average_grade
  end

  def attendance_rate
    object.attendance_rate
  end

  def student_performance_summary
    object.student_performance_summary
  end

  def recent_grades
    object.recent_grades(5).map do |grade|
      {
        id: grade.id,
        points: grade.points,
        letter_grade: grade.letter_grade,
        student_name: grade.student.full_name,
        created_at: grade.created_at
      }
    end
  end

  def recent_attendance
    object.recent_attendance(5).map do |attendance|
      {
        id: attendance.id,
        date: attendance.date,
        present: attendance.present,
        student_name: attendance.student.full_name,
        created_at: attendance.created_at
      }
    end
  end
end
