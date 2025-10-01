class Teacher < ApplicationRecord
  # Associations
  belongs_to :user
  has_many :courses, dependent: :destroy
  has_many :grades, dependent: :destroy
  has_many :attendances, dependent: :destroy

  # Validations
  validates :employee_id, presence: true, uniqueness: true
  validates :department, presence: true
  validates :phone, presence: true
  validates :address, presence: true

  # Scopes
  scope :active, -> { where(active: true) }
  scope :by_department, ->(department) { where(department: department) }

  # Methods
  def full_name
    user.full_name
  end

  def email
    user.email
  end

  def current_courses
    courses.includes(:students).where(active: true)
  end

  def total_students
    courses.joins(:enrollments).distinct.count('enrollments.student_id')
  end

  def average_grade_for_course(course_id)
    course_grades = grades.where(course_id: course_id)
    return 0.0 if course_grades.empty?
    
    course_grades.average(:points).round(2)
  end

  def attendance_rate_for_course(course_id)
    course_attendances = attendances.where(course_id: course_id)
    return 0.0 if course_attendances.empty?
    
    present_count = course_attendances.where(present: true).count
    total_count = course_attendances.count
    
    return 0.0 if total_count.zero?
    
    ((present_count.to_f / total_count) * 100).round(2)
  end
end
