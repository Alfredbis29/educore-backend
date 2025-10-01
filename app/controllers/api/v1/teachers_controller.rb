class Api::V1::TeachersController < Api::V1::ApplicationController
  before_action :set_teacher, only: [:show, :update, :destroy]

  def index
    authorize! :read, Teacher

    teachers = Teacher.includes(:user, :courses)
    
    # Apply filters
    teachers = teachers.where(active: true) if params[:active_only] == 'true'
    teachers = teachers.where(department: params[:department]) if params[:department].present?

    # Pagination
    page = params[:page] || 1
    per_page = params[:per_page] || 10
    teachers = teachers.page(page).per(per_page)

    render_success({
      teachers: teachers.map { |t| TeacherSerializer.new(t).serializable_hash[:data][:attributes] },
      pagination: {
        current_page: teachers.current_page,
        total_pages: teachers.total_pages,
        total_count: teachers.total_count,
        per_page: teachers.limit_value
      }
    }, 'Teachers retrieved successfully')
  end

  def show
    authorize! :read, @teacher

    render_success(
      TeacherSerializer.new(@teacher).serializable_hash[:data][:attributes],
      'Teacher retrieved successfully'
    )
  end

  def create
    authorize! :create, Teacher

    # Create user first
    user = User.new(user_params)
    user.role = 'teacher'
    
    if user.save
      teacher = Teacher.new(teacher_params)
      teacher.user = user
      
      if teacher.save
        render_success(
          TeacherSerializer.new(teacher).serializable_hash[:data][:attributes],
          'Teacher created successfully',
          :created
        )
      else
        user.destroy
        render_error(teacher.errors.full_messages.join(', '))
      end
    else
      render_error(user.errors.full_messages.join(', '))
    end
  end

  def update
    authorize! :update, @teacher

    if @teacher.update(teacher_params) && @teacher.user.update(user_params)
      render_success(
        TeacherSerializer.new(@teacher).serializable_hash[:data][:attributes],
        'Teacher updated successfully'
      )
    else
      render_error(@teacher.errors.full_messages.join(', '))
    end
  end

  def destroy
    authorize! :destroy, @teacher

    @teacher.update(active: false)
    render_success(nil, 'Teacher deactivated successfully')
  end

  private

  def set_teacher
    @teacher = Teacher.find(params[:id])
  end

  def teacher_params
    params.require(:teacher).permit(:employee_id, :department, :phone, :address, :qualification, :experience_years, :specialization)
  end

  def user_params
    params.require(:user).permit(:first_name, :last_name, :email, :password, :password_confirmation)
  end
end
