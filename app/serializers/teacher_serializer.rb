class TeacherSerializer < ActiveModel::Serializer
  attributes :id, :employee_id, :department, :phone, :address, :qualification, :experience_years, :specialization, :active, :created_at, :updated_at

  belongs_to :user, serializer: UserSerializer
  
  def full_name
    object.user.full_name
  end

  def email
    object.user.email
  end

  def current_courses
    object.current_courses.map do |course|
      {
        id: course.id,
        name: course.name,
        code: course.code,
        credits: course.credits,
        semester: course.semester,
        academic_year: course.academic_year
      }
    end
  end

  def total_students
    object.total_students
  end
end
