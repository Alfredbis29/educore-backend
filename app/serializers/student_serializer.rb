class StudentSerializer < ActiveModel::Serializer
  attributes :id, :student_id, :date_of_birth, :phone, :address, :grade, :parent_name, :parent_phone, :emergency_contact, :emergency_phone, :active, :created_at, :updated_at

  belongs_to :user, serializer: UserSerializer
  
  def full_name
    object.user.full_name
  end

  def email
    object.user.email
  end

  def current_gpa
    object.current_gpa
  end

  def attendance_percentage
    object.attendance_percentage
  end

  def recent_grades
    object.recent_grades(5).map do |grade|
      {
        id: grade.id,
        points: grade.points,
        letter_grade: grade.letter_grade,
        course_name: grade.course.name,
        created_at: grade.created_at
      }
    end
  end

  def recent_attendance
    object.recent_attendance(10).map do |attendance|
      {
        id: attendance.id,
        date: attendance.date,
        present: attendance.present,
        course_name: attendance.course.name,
        created_at: attendance.created_at
      }
    end
  end
end
