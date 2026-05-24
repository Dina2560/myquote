Rails.application.routes.draw do
  get "sessions/new"
  get "sessions/create"
  get "sessions/destroy"
  # Root path - Public Homepage
  root 'home#index'

  # Authentication Routes
  get    'login',  to: 'sessions#new'
  post   'login',  to: 'sessions#create'
  delete 'logout', to: 'sessions#destroy'

  # User Landing Pages
  get '/admin',    to: 'home#aindex'
  get '/userhome', to: 'home#uindex'

  # Resources
  resources :users
  resources :quotes
  resources :sources
  resources :categories
end