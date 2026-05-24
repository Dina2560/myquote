class QuotesController < ApplicationController
  before_action :require_login, except: [:index, :show]

  def index
    if params[:search].present?
      search_term = "%#{params[:search]}%"
      @quotes = Quote.where("qtext LIKE ?", search_term)
                     .includes(:user, :source, :categories)
                     .order(created_at: :desc)
    else
      @quotes = Quote.all.includes(:user, :source, :categories)
                     .order(created_at: :desc)
    end
  end

  def show
    @quote = Quote.find(params[:id])
  end

  def new
    @quote = Quote.new
  end

  def create
    @quote = Quote.new(quote_params)
    @quote.user = current_user

    if @quote.save
      redirect_to @quote, notice: "Quote was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @quote = Quote.find(params[:id])
  end

  def update
    @quote = Quote.find(params[:id])
    if @quote.update(quote_params)
      redirect_to @quote, notice: "Quote was successfully updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @quote = Quote.find(params[:id])
    @quote.destroy
    redirect_to quotes_path, notice: "Quote was successfully deleted."
  end

  private

  def quote_params
    params.expect(quote: [:qtext, :qyear, :qcom, :ispublic, :source_id, category_ids: []])
  end
end