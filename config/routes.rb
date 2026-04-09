Rails.application.routes.draw do
  namespace :Api do
    namespace :V1 do
      resources :payments
    end
  end
end
