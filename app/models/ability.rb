class Ability
  include CanCan::Ability

  def initialize(user)
    return unless user

    case user.role
    when 'admin'
      admin_abilities
    when 'teacher'
      teacher_abilities(user)
    when 'student'
      student_abilities(user)
    when 'parent'
      parent_abilities(user)
    end
  end

  private

  def admin_abilities
    can :manage, :all
  end

  def teacher_abilities(user)
    # Teachers can manage their own courses and related data
    can :read, :dashboard
    can :read, :analytics
    
    # Students
    can :read, Student
    can :update, Student
    
    # Teachers
    can :read, Teacher
    can :update, Teacher, id: user.teacher_profile&.id
    
    # Courses
    can :read, Course
    can :create, Course
    can :update, Course, teacher_id: user.teacher_profile&.id
    can :destroy, Course, teacher_id: user.teacher_profile&.id
    
    # Subjects
    can :read, Subject
    can :create, Subject
    can :update, Subject
    can :destroy, Subject
    
    # Grades
    can :manage, Grade, teacher_id: user.teacher_profile&.id
    
    # Attendance
    can :manage, Attendance, teacher_id: user.teacher_profile&.id
    
    # Transcripts
    can :read, Transcript
    can :create, Transcript
    can :update, Transcript
    can :destroy, Transcript
    
    # Reports
    can :read, :reports
  end

  def student_abilities(user)
    # Students can only read their own data
    can :read, :dashboard
    can :read, :analytics
    
    # Students
    can :read, Student, id: user.student_profile&.id
    can :update, Student, id: user.student_profile&.id
    
    # Teachers
    can :read, Teacher
    
    # Courses
    can :read, Course, id: user.student_profile&.courses&.pluck(:id)
    
    # Subjects
    can :read, Subject
    
    # Grades
    can :read, Grade, student_id: user.student_profile&.id
    
    # Attendance
    can :read, Attendance, student_id: user.student_profile&.id
    
    # Transcripts
    can :read, Transcript, student_id: user.student_profile&.id
    
    # Reports
    can :read, :reports
  end

  def parent_abilities(user)
    # Parents can read their children's data
    can :read, :dashboard
    can :read, :analytics
    
    # Students (their children)
    can :read, Student # This would need to be filtered by parent-child relationship
    
    # Teachers
    can :read, Teacher
    
    # Courses
    can :read, Course # This would need to be filtered by their children's courses
    
    # Subjects
    can :read, Subject
    
    # Grades (their children's)
    can :read, Grade # This would need to be filtered by their children
    
    # Attendance (their children's)
    can :read, Attendance # This would need to be filtered by their children
    
    # Transcripts (their children's)
    can :read, Transcript # This would need to be filtered by their children
    
    # Reports
    can :read, :reports
  end
end
