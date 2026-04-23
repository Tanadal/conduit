Rails.application.routes.draw do
  # 今ある articles 系の get ルートを全部消して、これ1行にする
  resources :articles

  root "articles#index"
end
