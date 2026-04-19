Rails.application.routes.draw do
  # Admin Panel
  mount RailsAdmin::Engine => '/admin', as: 'rails_admin'

  # Letter Opener
  if Rails.env.development?
    mount LetterOpenerWeb::Engine, at: "/letter_opener"
  end

  # Devise Authentication
  devise_for :users, controllers: {
    registrations: "users/registrations",
    sessions: "users/sessions"
  }

  # Health & PWA
  get "up" => "rails/health#show", as: :rails_health_check
  get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
  get "manifest" => "rails/pwa#manifest", as: :pwa_manifest

  # Root
  root "home#index"

  # Dashboard
  get "/dashboard", to: "dashboards#show", as: :dashboard

  # Profile
  get "/profile", to: "users#profile", as: :user_profile
  get "/profile/edit", to: "users#edit", as: :edit_user_profile
  patch "/profile", to: "users#update"
  put "/profile", to: "users#update"

  # Resources
  resources :service_providers, only: [:show, :index, :edit, :update]
  resources :public_profiles, only: [:show]
  resources :bookings, only: [:create]
  resources :availabilities, only: [:new, :create, :update, :destroy]
  resources :bookings, only: [:create, :show]
  resources :bookings do
    member do
      delete :cancel
    end
  end
end
