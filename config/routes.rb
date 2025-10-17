Rails.application.routes.draw do
  get 'pokeballs/create'
  get 'trainers/index'
  get 'trainers/show'
  root to: "pokemons#index"
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.

  resources :pokemons, only: [:index, :show] do
    resources :pokeballs, only: [:create]
  end
  resources :trainers, only: [:index, :show]
  # Defines the root path route ("/")
  # root "posts#index"
end
