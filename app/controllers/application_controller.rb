class ApplicationController < ActionController::Base
  # Make these methods available in views
  helper_method :current_user, :logged_in?, :is_administrator?

  def current_user
    @current_user ||= User.find_by(id: session[:user_id])
  end

  def logged_in?
    !current_user.nil?
  end

  def is_administrator?
    session[:is_admin] == true
  end

  private

  def require_login
    unless logged_in?
      flash[:error] = "You must be logged in to access this page."
      redirect_to login_path
    end
  end
end
