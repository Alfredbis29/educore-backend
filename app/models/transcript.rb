class Transcript < ApplicationRecord
  # Associations
  belongs_to :student
  belongs_to :course

  # Validations
  validates :semester, presence: true
  validates :academic_year, presence: true
  validates :gpa, presence: true, numericality: { in: 0..4.0 }
  validates :credits_earned, presence: true, numericality: { greater_than_or_equal_to: 0 }
  validates :student_id, uniqueness: { scope: [:course_id, :semester, :academic_year] }

  # Scopes
  scope :by_student, ->(student_id) { where(student_id: student_id) }
  scope :by_semester, ->(semester) { where(semester: semester) }
  scope :by_academic_year, ->(year) { where(academic_year: year) }
  scope :recent, -> { order(academic_year: :desc, semester: :desc) }

  # Methods
  def academic_standing
    case gpa
    when 3.5..4.0
      'Dean\'s List'
    when 3.0..3.49
      'Honor Roll'
    when 2.0..2.99
      'Good Standing'
    when 1.0..1.99
      'Academic Probation'
    else
      'Academic Suspension'
    end
  end

  def self.cumulative_gpa(student_id)
    transcripts = where(student_id: student_id)
    return 0.0 if transcripts.empty?
    
    total_quality_points = transcripts.sum { |t| t.gpa * t.credits_earned }
    total_credits = transcripts.sum(:credits_earned)
    
    return 0.0 if total_credits.zero?
    
    (total_quality_points / total_credits).round(2)
  end

  def self.total_credits_earned(student_id)
    where(student_id: student_id).sum(:credits_earned)
  end

  def self.semester_summary(student_id, semester, academic_year)
    where(student_id: student_id, semester: semester, academic_year: academic_year)
  end

  def self.academic_progress(student_id)
    transcripts = where(student_id: student_id).order(:academic_year, :semester)
    
    {
      total_credits: total_credits_earned(student_id),
      cumulative_gpa: cumulative_gpa(student_id),
      semesters_completed: transcripts.distinct.count(:semester),
      academic_standing: transcripts.last&.academic_standing
    }
  end
end
