class SourcesController < ApplicationController
  before_action :require_login
  before_action :authorize_admin, only: [:new, :create, :edit, :update, :destroy]

  def index
    @sources = Source.all.order(:fname)
  end

  def show
    @source = Source.find(params[:id])
  end

  def new
    @source = Source.new
  end

  def create
    @source = Source.new(source_params)
    if @source.save
      redirect_to sources_path, notice: "Philosopher created successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @source = Source.find(params[:id])
  end

  def update
    @source = Source.find(params[:id])
    if @source.update(source_params)
      redirect_to sources_path, notice: "Philosopher updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @source = Source.find(params[:id])
    @source.destroy
    redirect_to sources_path, notice: "Philosopher deleted."
  end

  private

  def source_params
    params.expect(source: [:fname, :lname, :byear, :dyear, :bio])
  end

  def authorize_admin
    unless is_administrator?
      redirect_to root_path, alert: "Only administrators can manage philosophers."
    end
  end
end