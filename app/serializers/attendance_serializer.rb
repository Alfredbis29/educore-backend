class AttendanceSerializer < ActiveModel::Serializer
  attributes :id, :date, :present, :notes, :created_at, :updated_at

  belongs_to :student, serializer: StudentSerializer
  belongs_to :course, serializer: CourseSerializer
  belongs_to :teacher, serializer: TeacherSerializer

  def status
    object.status
  end
end
