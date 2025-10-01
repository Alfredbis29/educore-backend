class Enrollment < ApplicationRecord
  # Associations
  belongs_to :student
  belongs_to :course

  # Validations
  validates :student_id, uniqueness: { scope: :course_id }
  validates :enrollment_date, presence: true
  validates :status, presence: true, inclusion: { in: %w[active completed dropped] }

  # Scopes
  scope :active, -> { where(status: 'active') }
  scope :completed, -> { where(status: 'completed') }
  scope :dropped, -> { where(status: 'dropped') }
  scope :by_course, ->(course_id) { where(course_id: course_id) }
  scope :by_student, ->(student_id) { where(student_id: student_id) }

  # Methods
  def active?
    status == 'active'
  end

  def completed?
    status == 'completed'
  end

  def dropped?
    status == 'dropped'
  end

  def self.enrollment_count_for_course(course_id)
    where(course_id: course_id, status: 'active').count
  end

  def self.student_courses(student_id)
    where(student_id: student_id, status: 'active').includes(:course)
  end

  def self.course_students(course_id)
    where(course_id: course_id, status: 'active').includes(:student)
  end
end
