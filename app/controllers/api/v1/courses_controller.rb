class Api::V1::CoursesController < Api::V1::ApplicationController
  before_action :set_course, only: [:show, :update, :destroy]

  def index
    authorize! :read, Course

    courses = Course.includes(:teacher, :subject, :students, :grades, :attendances)
    
    # Apply filters
    courses = courses.where(active: true) if params[:active_only] == 'true'
    courses = courses.where(semester: params[:semester]) if params[:semester].present?
    courses = courses.where(academic_year: params[:academic_year]) if params[:academic_year].present?
    courses = courses.where(teacher_id: params[:teacher_id]) if params[:teacher_id].present?
    courses = courses.where(subject_id: params[:subject_id]) if params[:subject_id].present?

    # Pagination
    page = params[:page] || 1
    per_page = params[:per_page] || 10
    courses = courses.page(page).per(per_page)

    render_success({
      courses: courses.map { |c| CourseSerializer.new(c).serializable_hash[:data][:attributes] },
      pagination: {
        current_page: courses.current_page,
        total_pages: courses.total_pages,
        total_count: courses.total_count,
        per_page: courses.limit_value
      }
    }, 'Courses retrieved successfully')
  end

  def show
    authorize! :read, @course

    render_success(
      CourseSerializer.new(@course).serializable_hash[:data][:attributes],
      'Course retrieved successfully'
    )
  end

  def create
    authorize! :create, Course

    course = Course.new(course_params)
    
    if course.save
      render_success(
        CourseSerializer.new(course).serializable_hash[:data][:attributes],
        'Course created successfully',
        :created
      )
    else
      render_error(course.errors.full_messages.join(', '))
    end
  end

  def update
    authorize! :update, @course

    if @course.update(course_params)
      render_success(
        CourseSerializer.new(@course).serializable_hash[:data][:attributes],
        'Course updated successfully'
      )
    else
      render_error(@course.errors.full_messages.join(', '))
    end
  end

  def destroy
    authorize! :destroy, @course

    @course.update(active: false)
    render_success(nil, 'Course deactivated successfully')
  end

  private

  def set_course
    @course = Course.find(params[:id])
  end

  def course_params
    params.require(:course).permit(:name, :code, :description, :credits, :semester, :academic_year, :teacher_id, :subject_id, :schedule, :room, :max_students)
  end
end
