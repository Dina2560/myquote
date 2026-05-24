class SessionsController < ApplicationController
  def new
  end

  def create
    user = User.find_by(email: params[:email].to_s.downcase.strip)

    if user && user.authenticate(params[:password])
      session[:user_id] = user.id
      session[:fname] = user.fname
      session[:is_admin] = user.is_admin

      redirect_to root_path, notice: "Logged in successfully!"
    else
      flash.now[:error] = "Invalid email or password. Please try again."
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    session.clear
    redirect_to root_path, notice: "You have been logged out."
  end
end
