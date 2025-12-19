Rails.application.routes.draw do
  resources :users
  resource :session, only: [:new, :create, :destroy]
  
  # Session routes with named paths
  get "login", to: "sessions#new", as: "login"
  post "login", to: "sessions#create"
  delete "logout", to: "sessions#destroy", as: "logout"
  
  root "home#index"
end
