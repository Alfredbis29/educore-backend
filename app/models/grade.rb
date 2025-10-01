class Grade < ApplicationRecord
  # Associations
  belongs_to :student
  belongs_to :course
  belongs_to :teacher

  # Validations
  validates :points, presence: true, numericality: { in: 0..100 }
  validates :letter_grade, presence: true
  validates :student_id, uniqueness: { scope: [:course_id, :assignment_name] }

  # Callbacks
  before_save :calculate_letter_grade

  # Scopes
  scope :by_course, ->(course_id) { where(course_id: course_id) }
  scope :by_student, ->(student_id) { where(student_id: student_id) }
  scope :by_teacher, ->(teacher_id) { where(teacher_id: teacher_id) }
  scope :recent, -> { order(created_at: :desc) }

  # Methods
  def grade_percentage
    points
  end

  def passed?
    points >= 60
  end

  def excellent?
    points >= 90
  end

  def good?
    points >= 80 && points < 90
  end

  def satisfactory?
    points >= 70 && points < 80
  end

  def needs_improvement?
    points >= 60 && points < 70
  end

  def failing?
    points < 60
  end

  private

  def calculate_letter_grade
    case points
    when 90..100
      self.letter_grade = 'A'
    when 80..89
      self.letter_grade = 'B'
    when 70..79
      self.letter_grade = 'C'
    when 60..69
      self.letter_grade = 'D'
    else
      self.letter_grade = 'F'
    end
  end
end
