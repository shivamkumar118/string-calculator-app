Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check
  namespace :api do
    post 'calculator/add', to: 'calculator#add'
  end
end
