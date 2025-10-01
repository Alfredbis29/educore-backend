Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Defines the root path route ("/")
  # root "articles#index"

  # API routes
  namespace :api do
    namespace :v1 do
      # Authentication routes
      devise_for :users, controllers: {
        sessions: 'api/v1/users/sessions',
        registrations: 'api/v1/users/registrations'
      }

      # Protected routes
      resources :users, only: [:index, :show, :update, :destroy]
      resources :students, only: [:index, :show, :create, :update, :destroy]
      resources :teachers, only: [:index, :show, :create, :update, :destroy]
      resources :courses, only: [:index, :show, :create, :update, :destroy]
      resources :subjects, only: [:index, :show, :create, :update, :destroy]
      resources :grades, only: [:index, :show, :create, :update, :destroy]
      resources :attendance, only: [:index, :show, :create, :update, :destroy]
      resources :transcripts, only: [:index, :show, :create, :update, :destroy]
      resources :reports, only: [:index, :show]
      
      # Dashboard
      get 'dashboard', to: 'dashboard#index'
      
      # Analytics
      get 'analytics/overview', to: 'analytics#overview'
      get 'analytics/student_performance', to: 'analytics#student_performance'
      get 'analytics/attendance_stats', to: 'analytics#attendance_stats'
    end
  end
end
