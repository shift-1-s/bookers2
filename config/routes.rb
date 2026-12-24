Rails.application.routes.draw do
  resources :books, only: [:new, :create, :edit, :update, :index, :show, :destroy] do 
    resource :favorite, only: [:create, :destroy] 
    resources :book_comments, only: [:create, :destroy]
  end
    # get "/users/sign_in", to: "sessions#new", as: :new_session
  # post "/users/sign_in", to: "sessions#create", as: :session
  # delete "/users", to: "sessions#destroy"
  resource :session, only: [:new, :create, :destroy]
  resources :users, only: [:new, :create, :index, :edit, :update ,:show] , path_names: { new: 'sign_up' } do
    member do
      get :followings
      get :followers
    end
    resources :relationships, only: [:create, :destroy]
  end


  
  resources :passwords, param: :token
  root to: "homes#top"
  get "home/about" , to: "homes#about" , as: :about
  get '/search', to: 'searches#search'

  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"
end
