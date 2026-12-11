Rails.application.routes.draw do
  root "articles#index"

  get "/articles", to: "articles#index"
  post "/articles", to: "articles#create", as: :create_article
end
