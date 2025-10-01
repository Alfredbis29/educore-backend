class Subject < ApplicationRecord
  # Associations
  has_many :courses, dependent: :destroy

  # Validations
  validates :name, presence: true, uniqueness: true
  validates :code, presence: true, uniqueness: true
  validates :description, presence: true

  # Scopes
  scope :active, -> { where(active: true) }
  scope :by_department, ->(department) { where(department: department) }

  # Methods
  def course_count
    courses.count
  end

  def active_courses
    courses.where(active: true)
  end

  def total_students
    courses.joins(:enrollments).distinct.count('enrollments.student_id')
  end

  def average_grade
    return 0.0 if courses.joins(:grades).empty?
    
    courses.joins(:grades).average('grades.points').round(2)
  end
end
