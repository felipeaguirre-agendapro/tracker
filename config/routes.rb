Rails.application.routes.draw do
  resource :session
  resources :passwords, param: :token

  # Registration API
  post "register", to: "registrations#create"

  # Tracker API endpoints (no auth)
  # Environment comes from X-Environment header (default: dev)
  %w[frontend bff backend].each do |repo|
    %w[in out log].each do |event|
      post "tracker/#{repo}/#{event}", to: "tracker#receive", defaults: { repository: repo, event_type: event }
    end
  end

  # Dashboard (authenticated)
  root "dashboard#index"

  get "up" => "rails/health#show", as: :rails_health_check
end
