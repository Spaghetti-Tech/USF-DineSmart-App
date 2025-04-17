Rails.application.routes.draw do
  

  get "users/show"
  devise_for :users, controllers: {
    registrations: 'users/registrations',
    sessions: 'users/sessions'
  } do
  end

  # creating path for showing the otp QR code, enable otp
  get 'enable_otp_show_qr', to: 'users#enable_otp_show_qr', as: 'enable_otp_show_qr'
  post 'enable_otp_verify', to: 'users#enable_otp_verify', as: 'enable_otp_verify'

  # verifying QR code, show the otp
  get 'users/otp', to: 'users#show_otp', as: 'user_otp'
  post 'users/otp', to: 'users#verify_otp', as: 'verify_user_otp' 
  post 'verify_otp', to: 'users/sessions#verify_otp'

  get "pages/index"
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"

  root "pages#index"
  get "pages/index"

  # User profile route
  get 'profile', to: 'users#show', as: 'profile'

  # meal filter route.
  get "filtered_meals/index"
  get "filtered_meals", to: "filtered_meals#index"

  # Menu product route
  resources :menu_products, only: [:show] do
    resources :reviews, only: [:new, :create]
  end

  # Views for Menu of Dining Hub and Bento Sushi
  get "/menus/bento_sushi", to: "menus#bento_sushi", as: :bento_sushi_menu
  get "/menus/dining_hub", to: "menus#dining_hub", as: :dining_hub_menu

  # Meal route
  resources :meals, only: [:show] do
  end

end
