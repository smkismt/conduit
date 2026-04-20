Rails.application.routes.draw do
  root "articles#index"
  # resources :articles
  # 手動で記載する場合、/:idは、なんでもマッチするので固定ルーティングを先に書かないとマッチしてしまう。
  get "articles", to: "articles#index", as: "articles"
  get "articles/new", as: "new_article"
  get "articles/:id", to: "articles#show", as: "article"
  get "articles/:id/edit", to: "articles#edit", as: "edit_article"
  post "articles", to: "articles#create", as: nil
  patch "articles/:id", to: "articles#update", as: nil
  put "articles/:id", to: "articles#update", as: nil
  delete "articles/:id", to: "articles#destroy", as: nil

  get "up" => "rails/health#show", as: :rails_health_check
end
