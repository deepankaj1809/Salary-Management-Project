Rails.application.routes.draw do
  resources :employees, only: [ :index, :create, :show, :update, :destroy ] do
    member do
      get :salary
    end

    collection do
      get "metrics/country", to: "employees#country_metrics"
      get "metrics/job_title", to: "employees#job_title_metrics"
    end
  end
end
