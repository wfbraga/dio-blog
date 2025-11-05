Rails.application.routes.draw do
  get "blog/index"
  get "up" => "rails/health#show", as: :rails_health_check

  scope "/admin" do
    get "/", to: "posts#index", as: :admin_root
    resources :posts
  end

  root "blog#index"
end
