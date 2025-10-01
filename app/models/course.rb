class Course < ApplicationRecord
  # Associations
  belongs_to :teacher
  belongs_to :subject
  has_many :enrollments, dependent: :destroy
  has_many :students, through: :enrollments
  has_many :grades, dependent: :destroy
  has_many :attendances, dependent: :destroy

  # Validations
  validates :name, presence: true
  validates :code, presence: true, uniqueness: true
  validates :credits, presence: true, numericality: { greater_than: 0 }
  validates :semester, presence: true
  validates :academic_year, presence: true

  # Scopes
  scope :active, -> { where(active: true) }
  scope :by_semester, ->(semester) { where(semester: semester) }
  scope :by_academic_year, ->(year) { where(academic_year: year) }
  scope :by_teacher, ->(teacher_id) { where(teacher_id: teacher_id) }

  # Methods
  def enrollment_count
    enrollments.count
  end

  def average_grade
    return 0.0 if grades.empty?
    
    grades.average(:points).round(2)
  end

  def attendance_rate
    return 0.0 if attendances.empty?
    
    present_count = attendances.where(present: true).count
    total_count = attendances.count
    
    return 0.0 if total_count.zero?
    
    ((present_count.to_f / total_count) * 100).round(2)
  end

  def recent_grades(limit = 10)
    grades.includes(:student).order(created_at: :desc).limit(limit)
  end

  def recent_attendance(limit = 10)
    attendances.includes(:student).order(created_at: :desc).limit(limit)
  end

  def student_performance_summary
    {
      total_students: enrollment_count,
      average_grade: average_grade,
      attendance_rate: attendance_rate,
      high_performers: grades.where('points >= ?', 90).count,
      low_performers: grades.where('points < ?', 60).count
    }
  end
end
