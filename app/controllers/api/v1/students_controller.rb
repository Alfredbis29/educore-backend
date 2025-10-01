class Api::V1::StudentsController < Api::V1::ApplicationController
  before_action :set_student, only: [:show, :update, :destroy]

  def index
    authorize! :read, Student

    students = Student.includes(:user, :courses, :grades, :attendances)
    
    # Apply filters
    students = students.where(active: true) if params[:active_only] == 'true'
    students = students.where(grade: params[:grade]) if params[:grade].present?
    students = students.joins(:courses).where(courses: { id: params[:course_id] }) if params[:course_id].present?

    # Pagination
    page = params[:page] || 1
    per_page = params[:per_page] || 10
    students = students.page(page).per(per_page)

    render_success({
      students: students.map { |s| StudentSerializer.new(s).serializable_hash[:data][:attributes] },
      pagination: {
        current_page: students.current_page,
        total_pages: students.total_pages,
        total_count: students.total_count,
        per_page: students.limit_value
      }
    }, 'Students retrieved successfully')
  end

  def show
    authorize! :read, @student

    render_success(
      StudentSerializer.new(@student).serializable_hash[:data][:attributes],
      'Student retrieved successfully'
    )
  end

  def create
    authorize! :create, Student

    # Create user first
    user = User.new(user_params)
    user.role = 'student'
    
    if user.save
      student = Student.new(student_params)
      student.user = user
      
      if student.save
        render_success(
          StudentSerializer.new(student).serializable_hash[:data][:attributes],
          'Student created successfully',
          :created
        )
      else
        user.destroy
        render_error(student.errors.full_messages.join(', '))
      end
    else
      render_error(user.errors.full_messages.join(', '))
    end
  end

  def update
    authorize! :update, @student

    if @student.update(student_params) && @student.user.update(user_params)
      render_success(
        StudentSerializer.new(@student).serializable_hash[:data][:attributes],
        'Student updated successfully'
      )
    else
      render_error(@student.errors.full_messages.join(', '))
    end
  end

  def destroy
    authorize! :destroy, @student

    @student.update(active: false)
    render_success(nil, 'Student deactivated successfully')
  end

  private

  def set_student
    @student = Student.find(params[:id])
  end

  def student_params
    params.require(:student).permit(:student_id, :date_of_birth, :phone, :address, :grade, :parent_name, :parent_phone, :emergency_contact, :emergency_phone)
  end

  def user_params
    params.require(:user).permit(:first_name, :last_name, :email, :password, :password_confirmation)
  end
end
