class Api::V1::ApplicationController < ApplicationController
  before_action :authenticate_user!
  before_action :configure_permitted_parameters, if: :devise_controller?

  protected

  def configure_permitted_parameters
    devise_parameter_sanitizer.permit(:sign_up, keys: [:first_name, :last_name, :role])
    devise_parameter_sanitizer.permit(:account_update, keys: [:first_name, :last_name, :role])
  end

  private

  def current_ability
    @current_ability ||= Ability.new(current_user)
  end

  def authorize!(action, subject)
    raise CanCan::AccessDenied unless current_ability.can?(action, subject)
  end

  def render_error(message, status = :unprocessable_entity)
    render json: { error: message }, status: status
  end

  def render_success(data, message = 'Success', status = :ok)
    render json: { message: message, data: data }, status: status
  end
end
