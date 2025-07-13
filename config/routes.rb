Rails.application.routes.draw do
  devise_for :users
  
  authenticated :user do
    root 'dashboard#index', as: :authenticated_root
  end
  
  root 'pages#home'
  
  resources :input_sources, only: [:new, :create]
  get 'dashboard', to: 'dashboard#index'
end
