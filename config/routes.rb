Rails.application.routes.draw do
  resources :employees, only: [:index, :create, :show, :update, :destroy] do
    member do
        get :salary
    end
  end
end
