class ApplicationController < ActionController::API
  include ActionController::MimeResponds
  include CanCan::ControllerAdditions

  # Handle exceptions
  rescue_from CanCan::AccessDenied do |exception|
    render json: { error: 'Access denied' }, status: :forbidden
  end

  rescue_from ActiveRecord::RecordNotFound do |exception|
    render json: { error: 'Record not found' }, status: :not_found
  end

  rescue_from ActiveRecord::RecordInvalid do |exception|
    render json: { error: exception.message }, status: :unprocessable_entity
  end

  rescue_from StandardError do |exception|
    Rails.logger.error "Unexpected error: #{exception.message}"
    Rails.logger.error exception.backtrace.join("\n")
    
    render json: { error: 'Internal server error' }, status: :internal_server_error
  end

  # Set current ability for CanCanCan
  def current_ability
    @current_ability ||= Ability.new(current_user)
  end

  # Override CanCanCan's current_ability method
  def current_ability
    @current_ability ||= Ability.new(current_user)
  end

  private

  def render_error(message, status = :unprocessable_entity)
    render json: { error: message }, status: status
  end

  def render_success(data, message = 'Success', status = :ok)
    render json: { message: message, data: data }, status: status
  end
end
