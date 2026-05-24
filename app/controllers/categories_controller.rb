class CategoriesController < ApplicationController
  before_action :require_login
  before_action :authorize_admin, only: [:new, :create, :edit, :update, :destroy]

  def index
    @categories = Category.all.order(:catname)
  end

  def show
    @category = Category.find(params[:id])
  end

  def new
    @category = Category.new
  end

  def create
    @category = Category.new(category_params)
    if @category.save
      redirect_to categories_path, notice: "Category created successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @category = Category.find(params[:id])
  end

  def update
    @category = Category.find(params[:id])
    if @category.update(category_params)
      redirect_to categories_path, notice: "Category updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @category = Category.find(params[:id])
    @category.destroy
    redirect_to categories_path, notice: "Category deleted."
  end

  private

  def category_params
    params.expect(category: [:catname])
  end

  def authorize_admin
    unless is_administrator?
      redirect_to root_path, alert: "Only administrators can manage categories."
    end
  end
end