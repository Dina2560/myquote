class HomeController < ApplicationController
  def index
    # Show 10 most recent public quotes on the homepage
    @recent_quotes = Quote.where(ispublic: true)
                          .includes(:user, :source)
                          .order(created_at: :desc)
                          .limit(10)
  end

  def aindex
    # Admin landing page 
  end

  def uindex
    # Standard user landing page 
  end
end
