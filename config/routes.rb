Rails.application.routes.draw do
  root "physicians#index"

  resources :physicians, only: [:index, :show] do
    resources :appointments, only: [:index, :create, :destroy]
  end
end
