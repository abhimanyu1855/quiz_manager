Rails.application.routes.draw do
  # Authentication routes
  get 'signup', to: 'users#new', as: :signup
  post 'signup', to: 'users#create'
  get 'login', to: 'sessions#new', as: :login
  post 'login', to: 'sessions#create'
  delete 'logout', to: 'sessions#destroy', as: :logout

  # Admin routes
  namespace :admin do
    resources :quizzes do
      member do
        patch :toggle_publish
      end
    end
    get 'dashboard', to: 'dashboard#index', as: :dashboard
  end

  # User dashboard
  get 'my-results', to: 'user_dashboard#index', as: :my_results

  # Public routes
  resources :quizzes, only: [:index, :show] do
    resources :attempts, only: [:create, :show], controller: 'quiz_attempts'
  end

  # Health check
  get "up" => "rails/health#show", as: :rails_health_check

  # Root path
  root "quizzes#index"
end
