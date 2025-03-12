class Api::V1::SessionsController < ApplicationController
    def create
      user = User.find_by(email: params[:email])
      if user && user.authenticate(params[:password])
        token = JsonWebToken.encode(user_id: user.id)
        render json: { token: token, message: 'Login successful' }, status: :ok
      else
        render json: { error: 'Invalid email or password' }, status: :unauthorized
      end
    end
  
    def destroy
      render json: { message: 'Logged out successfully' }, status: :ok
    end
  end
  