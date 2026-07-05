class ApplicationController < ActionController::API
  def authenticate_request!
    header = request.headers["Authorization"]
    token = header.split(" ").last if header

    decoded = JsonWebToken.decode(token)

    if decoded && (user = User.find_by(id: decoded[:user_id]))
      @current_user = user
    else
      render json: { errors: [ "Unauthorized" ] }, status: :unauthorized
    end
  end

  def current_user
    @current_user
  end
end
