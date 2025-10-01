class Student < ApplicationRecord
  # Associations
  belongs_to :user
  has_many :enrollments, dependent: :destroy
  has_many :courses, through: :enrollments
  has_many :grades, dependent: :destroy
  has_many :attendances, dependent: :destroy
  has_many :transcripts, dependent: :destroy

  # Validations
  validates :student_id, presence: true, uniqueness: true
  validates :date_of_birth, presence: true
  validates :phone, presence: true
  validates :address, presence: true

  # Scopes
  scope :active, -> { where(active: true) }
  scope :by_grade, ->(grade) { where(grade: grade) }

  # Methods
  def full_name
    user.full_name
  end

  def email
    user.email
  end

  def current_gpa
    return 0.0 if grades.empty?
    
    total_points = grades.sum { |grade| grade.points }
    total_credits = grades.sum { |grade| grade.course.credits }
    
    return 0.0 if total_credits.zero?
    
    (total_points / total_credits).round(2)
  end

  def attendance_percentage(course_id = nil)
    if course_id
      course_attendances = attendances.where(course_id: course_id)
    else
      course_attendances = attendances
    end
    
    return 0.0 if course_attendances.empty?
    
    present_count = course_attendances.where(present: true).count
    total_count = course_attendances.count
    
    return 0.0 if total_count.zero?
    
    ((present_count.to_f / total_count) * 100).round(2)
  end

  def recent_grades(limit = 5)
    grades.includes(:course).order(created_at: :desc).limit(limit)
  end

  def recent_attendance(limit = 10)
    attendances.includes(:course).order(created_at: :desc).limit(limit)
  end
end
