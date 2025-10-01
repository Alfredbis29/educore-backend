class SubjectSerializer < ActiveModel::Serializer
  attributes :id, :name, :code, :description, :department, :active, :created_at, :updated_at

  def course_count
    object.course_count
  end

  def total_students
    object.total_students
  end

  def average_grade
    object.average_grade
  end
end
