class UsersController < ApplicationController
  before_action :require_login, except: [:new, :create]
  before_action :authorize_admin, only: [:index, :edit, :update, :destroy]
  before_action :set_user, only: [:show, :edit, :update, :destroy]

  # GET /users - Admin only
  def index
    @users = User.all.order(:fname)
  end

  # GET /users/1
  def show
  end

  # GET /users/new (Public Sign Up)
  def new
    @user = User.new
  end

  # POST /users (Public Sign Up)
  def create
    @user = User.new(user_params)
    @user.status ||= "Active"
    if @user.save
      session[:user_id] = @user.id
      session[:fname] = @user.fname
      session[:is_admin] = @user.is_admin
      redirect_to root_path, notice: "Account created successfully! Welcome to MyQuote."
    else
      render :new, status: :unprocessable_entity
    end
  end

  # GET /users/1/edit
  def edit
  end

  # PATCH/PUT /users/1
  def update
    if @user.update(user_params)
      redirect_to users_path, notice: "User was successfully updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  # DELETE /users/1
  def destroy
    if @user == current_user
      redirect_to users_path, alert: "You cannot delete your own account."
    else
      if @user.destroy
        redirect_to users_path, notice: "User was successfully deleted."
      else
        redirect_to users_path, alert: "Could not delete user. Please try again."
      end
    end
  end

  private

  def set_user
    @user = User.find(params[:id])
  end

  def user_params
    params.expect(user: [:fname, :lname, :email, :password,
                        :password_confirmation, :is_admin, :status])
  end

  def authorize_admin
    unless is_administrator?
      redirect_to root_path, alert: "Only administrators can access user management."
    end
  end
end