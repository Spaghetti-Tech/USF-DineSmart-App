class ApplicationController < ActionController::API
  before_action :authenticate_user!, except: [:signup, :login] # Require authentication for most actions
  # skip_before_action :verify_authenticity_token # 🔥 This fixes the 403 Forbidden issue

  def authenticate_user!
    token = request.headers['Authorization']
    decoded_token = JsonWebToken.decode(token)

    if decoded_token
      @current_user = User.find_by(id: decoded_token[:user_id])
    else
      render json: { error: 'Unauthorized' }, status: :unauthorized
    end
  end

  def current_user
    @current_user
  end
end

