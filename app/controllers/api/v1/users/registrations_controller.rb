class Api::V1::Users::RegistrationsController < Devise::RegistrationsController
  respond_to :json

  before_action :configure_sign_up_params, only: [:create]
  before_action :configure_account_update_params, only: [:update]

  private

  def configure_sign_up_params
    devise_parameter_sanitizer.permit(:sign_up, keys: [:first_name, :last_name, :role])
  end

  def configure_account_update_params
    devise_parameter_sanitizer.permit(:account_update, keys: [:first_name, :last_name, :role])
  end

  def respond_with(resource, _opts = {})
    if resource.persisted?
      render json: {
        message: 'Signed up successfully.',
        user: UserSerializer.new(resource).serializable_hash[:data][:attributes],
        token: request.env['warden-jwt_auth.token']
      }, status: :created
    else
      render json: {
        message: 'User could not be created successfully.',
        errors: resource.errors.full_messages
      }, status: :unprocessable_entity
    end
  end
end
