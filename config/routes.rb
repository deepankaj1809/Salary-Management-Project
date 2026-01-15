Rails.application.routes.draw do
  resources :employees, only: [:index, :create, :show, :update, :destroy]
end
