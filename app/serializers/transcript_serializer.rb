class TranscriptSerializer < ActiveModel::Serializer
  attributes :id, :semester, :academic_year, :gpa, :credits_earned, :grade_points, :quality_points, :created_at, :updated_at

  belongs_to :student, serializer: StudentSerializer
  belongs_to :course, serializer: CourseSerializer

  def academic_standing
    object.academic_standing
  end
end
