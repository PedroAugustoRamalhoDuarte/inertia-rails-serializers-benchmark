Rails.application.routes.draw do
  resources :comments
  get 'posts/benchmark_alba', to: 'posts#benchmark_alba'
  get 'posts/benchmark_ams', to: 'posts#benchmark_ams'
  get 'posts/benchmark_panko', to: 'posts#benchmark_panko'
  get 'posts/benchmark_oj', to: 'posts#benchmark_oj'
  resources :posts
  get 'inertia-example', to: 'inertia_example#index'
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
