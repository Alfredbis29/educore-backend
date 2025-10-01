class Api::V1::AttendanceController < Api::V1::ApplicationController
  before_action :set_attendance, only: [:show, :update, :destroy]

  def index
    authorize! :read, Attendance

    attendances = Attendance.includes(:student, :course, :teacher)
    
    # Apply filters
    attendances = attendances.where(student_id: params[:student_id]) if params[:student_id].present?
    attendances = attendances.where(course_id: params[:course_id]) if params[:course_id].present?
    attendances = attendances.where(teacher_id: params[:teacher_id]) if params[:teacher_id].present?
    attendances = attendances.where(present: params[:present]) if params[:present].present?
    
    if params[:date_from].present? && params[:date_to].present?
      attendances = attendances.where(date: params[:date_from]..params[:date_to])
    end

    # Pagination
    page = params[:page] || 1
    per_page = params[:per_page] || 10
    attendances = attendances.page(page).per(per_page)

    render_success({
      attendances: attendances.map { |a| AttendanceSerializer.new(a).serializable_hash[:data][:attributes] },
      pagination: {
        current_page: attendances.current_page,
        total_pages: attendances.total_pages,
        total_count: attendances.total_count,
        per_page: attendances.limit_value
      }
    }, 'Attendance records retrieved successfully')
  end

  def show
    authorize! :read, @attendance

    render_success(
      AttendanceSerializer.new(@attendance).serializable_hash[:data][:attributes],
      'Attendance record retrieved successfully'
    )
  end

  def create
    authorize! :create, Attendance

    attendance = Attendance.new(attendance_params)
    
    if attendance.save
      render_success(
        AttendanceSerializer.new(attendance).serializable_hash[:data][:attributes],
        'Attendance record created successfully',
        :created
      )
    else
      render_error(attendance.errors.full_messages.join(', '))
    end
  end

  def update
    authorize! :update, @attendance

    if @attendance.update(attendance_params)
      render_success(
        AttendanceSerializer.new(@attendance).serializable_hash[:data][:attributes],
        'Attendance record updated successfully'
      )
    else
      render_error(@attendance.errors.full_messages.join(', '))
    end
  end

  def destroy
    authorize! :destroy, @attendance

    @attendance.destroy
    render_success(nil, 'Attendance record deleted successfully')
  end

  def bulk_create
    authorize! :create, Attendance

    attendances = []
    errors = []

    params[:attendances].each do |attendance_data|
      attendance = Attendance.new(attendance_data.permit(:student_id, :course_id, :teacher_id, :date, :present, :notes))
      
      if attendance.save
        attendances << attendance
      else
        errors << { student_id: attendance.student_id, errors: attendance.errors.full_messages }
      end
    end

    if errors.empty?
      render_success(
        attendances.map { |a| AttendanceSerializer.new(a).serializable_hash[:data][:attributes] },
        'Bulk attendance records created successfully',
        :created
      )
    else
      render_error("Some records failed to save: #{errors}")
    end
  end

  def statistics
    authorize! :read, Attendance

    course_id = params[:course_id]
    student_id = params[:student_id]

    if course_id
      stats = {
        total_records: Attendance.where(course_id: course_id).count,
        present_count: Attendance.where(course_id: course_id, present: true).count,
        absent_count: Attendance.where(course_id: course_id, present: false).count,
        attendance_rate: Attendance.attendance_rate_for_course(course_id)
      }
    elsif student_id
      stats = {
        total_records: Attendance.where(student_id: student_id).count,
        present_count: Attendance.where(student_id: student_id, present: true).count,
        absent_count: Attendance.where(student_id: student_id, present: false).count,
        attendance_rate: Attendance.attendance_rate_for_student(student_id)
      }
    else
      stats = {
        total_records: Attendance.count,
        present_count: Attendance.where(present: true).count,
        absent_count: Attendance.where(present: false).count,
        attendance_rate: 0
      }
    end

    render_success(stats, 'Attendance statistics retrieved successfully')
  end

  private

  def set_attendance
    @attendance = Attendance.find(params[:id])
  end

  def attendance_params
    params.require(:attendance).permit(:student_id, :course_id, :teacher_id, :date, :present, :notes)
  end
end
