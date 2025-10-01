class Api::V1::TranscriptsController < Api::V1::ApplicationController
  before_action :set_transcript, only: [:show, :update, :destroy]

  def index
    authorize! :read, Transcript

    transcripts = Transcript.includes(:student, :course)
    
    # Apply filters
    transcripts = transcripts.where(student_id: params[:student_id]) if params[:student_id].present?
    transcripts = transcripts.where(course_id: params[:course_id]) if params[:course_id].present?
    transcripts = transcripts.where(semester: params[:semester]) if params[:semester].present?
    transcripts = transcripts.where(academic_year: params[:academic_year]) if params[:academic_year].present?

    # Pagination
    page = params[:page] || 1
    per_page = params[:per_page] || 10
    transcripts = transcripts.page(page).per(per_page)

    render_success({
      transcripts: transcripts.map { |t| TranscriptSerializer.new(t).serializable_hash[:data][:attributes] },
      pagination: {
        current_page: transcripts.current_page,
        total_pages: transcripts.total_pages,
        total_count: transcripts.total_count,
        per_page: transcripts.limit_value
      }
    }, 'Transcripts retrieved successfully')
  end

  def show
    authorize! :read, @transcript

    render_success(
      TranscriptSerializer.new(@transcript).serializable_hash[:data][:attributes],
      'Transcript retrieved successfully'
    )
  end

  def create
    authorize! :create, Transcript

    transcript = Transcript.new(transcript_params)
    
    if transcript.save
      render_success(
        TranscriptSerializer.new(transcript).serializable_hash[:data][:attributes],
        'Transcript created successfully',
        :created
      )
    else
      render_error(transcript.errors.full_messages.join(', '))
    end
  end

  def update
    authorize! :update, @transcript

    if @transcript.update(transcript_params)
      render_success(
        TranscriptSerializer.new(@transcript).serializable_hash[:data][:attributes],
        'Transcript updated successfully'
      )
    else
      render_error(@transcript.errors.full_messages.join(', '))
    end
  end

  def destroy
    authorize! :destroy, @transcript

    @transcript.destroy
    render_success(nil, 'Transcript deleted successfully')
  end

  def student_transcript
    authorize! :read, Transcript

    student_id = params[:student_id]
    student = Student.find(student_id)
    
    # Get all transcripts for the student
    transcripts = Transcript.where(student_id: student_id).includes(:course)
    
    # Calculate cumulative statistics
    cumulative_stats = {
      total_credits: Transcript.total_credits_earned(student_id),
      cumulative_gpa: Transcript.cumulative_gpa(student_id),
      academic_standing: transcripts.last&.academic_standing
    }

    # Group by semester and academic year
    semester_groups = transcripts.group_by { |t| [t.academic_year, t.semester] }
    
    semester_data = semester_groups.map do |(year, semester), semester_transcripts|
      {
        academic_year: year,
        semester: semester,
        gpa: semester_transcripts.average(:gpa)&.round(2) || 0,
        credits_earned: semester_transcripts.sum(:credits_earned),
        courses: semester_transcripts.map { |t| TranscriptSerializer.new(t).serializable_hash[:data][:attributes] }
      }
    end

    render_success({
      student: StudentSerializer.new(student).serializable_hash[:data][:attributes],
      cumulative_stats: cumulative_stats,
      semester_data: semester_data.sort_by { |s| [s[:academic_year], s[:semester]] }
    }, 'Student transcript retrieved successfully')
  end

  def academic_progress
    authorize! :read, Transcript

    student_id = params[:student_id]
    progress = Transcript.academic_progress(student_id)

    render_success(progress, 'Academic progress retrieved successfully')
  end

  private

  def set_transcript
    @transcript = Transcript.find(params[:id])
  end

  def transcript_params
    params.require(:transcript).permit(:student_id, :course_id, :semester, :academic_year, :gpa, :credits_earned, :grade_points, :quality_points)
  end
end
