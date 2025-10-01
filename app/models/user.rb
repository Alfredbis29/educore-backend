class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable, :jwt_authenticatable,
         jwt_revocation_strategy: JwtDenylist

  # Enums for user roles
  enum role: { admin: 0, teacher: 1, student: 2, parent: 3 }

  # Associations
  has_one :student_profile, dependent: :destroy
  has_one :teacher_profile, dependent: :destroy
  has_many :user_permissions, dependent: :destroy
  has_many :permissions, through: :user_permissions

  # Validations
  validates :email, presence: true, uniqueness: true
  validates :role, presence: true
  validates :first_name, presence: true
  validates :last_name, presence: true

  # Callbacks
  after_create :assign_default_permissions

  # Methods
  def full_name
    "#{first_name} #{last_name}"
  end

  def can?(action, resource)
    return true if admin?
    
    permissions.exists?(action: action, resource: resource)
  end

  def student?
    role == 'student'
  end

  def teacher?
    role == 'teacher'
  end

  def admin?
    role == 'admin'
  end

  def parent?
    role == 'parent'
  end

  private

  def assign_default_permissions
    case role
    when 'admin'
      Permission.all.each do |permission|
        user_permissions.create(permission: permission)
      end
    when 'teacher'
      teacher_permissions.each do |permission|
        user_permissions.create(permission: permission)
      end
    when 'student'
      student_permissions.each do |permission|
        user_permissions.create(permission: permission)
      end
    when 'parent'
      parent_permissions.each do |permission|
        user_permissions.create(permission: permission)
      end
    end
  end

  def teacher_permissions
    Permission.where(resource: ['courses', 'students', 'attendance', 'grades'])
  end

  def student_permissions
    Permission.where(resource: ['transcripts', 'attendance'], action: ['read'])
  end

  def parent_permissions
    Permission.where(resource: ['students', 'transcripts', 'attendance'], action: ['read'])
  end
end
