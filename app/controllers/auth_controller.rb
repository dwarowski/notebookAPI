class AuthController < ApplicationController
  def register
    user = User.new(user_params)
    if user.save
      render json: { token: user.token }, status: :created
    else
      render json: { errors: user.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def login
    user = User.find_by(username: params[:username])
    if user&.authenticate(params[:password])
      user.regenerate_api_key
      render json: { token: user.token }
    else
      render json: { error: 'Invalid username or password' }, status: :unauthorized
    end
  end

  private

  def user_params
    params.permit(:username, :password)
  end
end
