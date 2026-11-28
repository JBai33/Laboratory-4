class SessionsController < ApplicationController
  skip_before_action :require_login!, only: %i[new create]

  def new
  if session[:user_id].present?
    redirect_to root_path
  end
end

  def create
    user = User.find_by(email: params[:email].to_s.strip.downcase)

    if user&.authenticate(params[:password])
      reset_session
      session[:user_id] = user.id
      redirect_to root_path, notice: "Logged in successfully."
    else
      flash.now[:alert] = "Invalid email or password."
      render :new, status: :unprocessable_content
    end
  end

  def destroy
    reset_session
    redirect_to login_path, notice: "Logged out."
  end
end