class Attendance < ApplicationRecord
  # Associations
  belongs_to :student
  belongs_to :course
  belongs_to :teacher

  # Validations
  validates :date, presence: true
  validates :student_id, uniqueness: { scope: [:course_id, :date] }
  validates :present, inclusion: { in: [true, false] }

  # Scopes
  scope :present, -> { where(present: true) }
  scope :absent, -> { where(present: false) }
  scope :by_course, ->(course_id) { where(course_id: course_id) }
  scope :by_student, ->(student_id) { where(student_id: student_id) }
  scope :by_teacher, ->(teacher_id) { where(teacher_id: teacher_id) }
  scope :by_date_range, ->(start_date, end_date) { where(date: start_date..end_date) }
  scope :recent, -> { order(date: :desc) }

  # Methods
  def status
    present? ? 'Present' : 'Absent'
  end

  def self.attendance_rate_for_student(student_id, course_id = nil)
    scope = where(student_id: student_id)
    scope = scope.where(course_id: course_id) if course_id
    
    return 0.0 if scope.empty?
    
    present_count = scope.where(present: true).count
    total_count = scope.count
    
    return 0.0 if total_count.zero?
    
    ((present_count.to_f / total_count) * 100).round(2)
  end

  def self.attendance_rate_for_course(course_id)
    scope = where(course_id: course_id)
    
    return 0.0 if scope.empty?
    
    present_count = scope.where(present: true).count
    total_count = scope.count
    
    return 0.0 if total_count.zero?
    
    ((present_count.to_f / total_count) * 100).round(2)
  end

  def self.monthly_attendance(student_id, month, year)
    start_date = Date.new(year, month, 1)
    end_date = start_date.end_of_month
    
    where(student_id: student_id, date: start_date..end_date)
  end

  def self.weekly_attendance(student_id, week_start)
    week_end = week_start + 6.days
    
    where(student_id: student_id, date: week_start..week_end)
  end
end
