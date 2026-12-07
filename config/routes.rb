Rails.app.routes.draw do
  draw :doc
  draw :job
  draw :log
  draw :meta
  draw :pg
  draw :roled
  draw :statis

  scope 'rails/active_storage', module: :com, defaults: { business: 'com' } do
    resources :direct_uploads, only: [:create]
    resources :disk, param: :encoded_token, only: [:update]
  end

  controller :home do
    get :index
  end

  resources :configurations, only: [] do
    collection do
      get 'ios_v1'
      get 'android_v1'
    end
  end

  namespace :board, defaults: { namespace: 'board' } do
    root 'home#index' unless has_named_route? 'board_root'
  end

  namespace :panel, defaults: { namespace: 'panel' } do
    root 'home#index' unless has_named_route? 'panel_root'
  end

  namespace :admin, defaults: { namespace: 'admin' } do
    root 'home#index' unless has_named_route? 'admin_root'
  end

  namespace :partner, defaults: { namespace: 'partner' } do
    root 'home#index' unless has_named_route? 'partner_root'
    controller :home do
      post :share
    end
  end

  namespace :my, defaults: { namespace: 'me' } do
    root 'home#index' unless has_named_route? 'my_root'
  end

  namespace :me, defaults: { namespace: 'me' } do
    root 'home#index' unless has_named_route? 'me_root'
    controller :home do
      post :share
    end
  end

  namespace :our, defaults: { namespace: 'our' } do
    root 'home#index' unless has_named_route? 'our_root'
  end

  scope :rails, module: 'com', as: :rails_ext, defaults: { business: 'com' } do
    resources :videos, only: [:show] do
      member do
        put :transfer
      end
    end
    resources :audios, only: [:show] do
      member do
        put :transfer
      end
    end
    resources :pdfs, only: [:show] do
      member do
        get :png
        get :jpg
      end
    end
  end

  scope module: 'com', defaults: { business: 'com' } do
    controller :common do
      get :infos
      get :cache_list
      get :enum_list
      get :qrcode
      get :test_raise
      get :cancel
      post :actions
      post :geo
      match :deploy, via: [:get, :post]
      get :state_return
      get 'assets/*path' => :asset, constraints: ->(req) { [:jpeg, :png, :webp].include? req.format.symbol }
    end
    controller :log do
      get '/not_founds' => :index
      post '/csp_violation_report' => :csp
    end
    controller :home do
      get :raw
    end
    resources :nodes, only: [] do
      collection do
        get :children
        get :outer
        get :outer_search
      end
    end
    resources :blob_temps
    resources :filters do
      collection do
        post :detect
        post :column
        post :column_single
      end
    end
  end

  namespace :com, defaults: { business: 'com' } do
    namespace :my, defaults: { namespace: 'my' } do
      resources :ssh_keys do
        member do
          post :deploy
          get :remote_status
        end
      end
    end
    namespace :admin, defaults: { namespace: 'admin' } do
      resource :organ
      resources :blob_defaults do
        collection do
          match :add, via: [:get, :post]
          post :sync
        end
      end
    end
    namespace :panel, defaults: { namespace: 'panel' } do
      root 'home#index'
      scope path: 'puma' do
        controller :puma do
          get :stats
          get :thread_stats
        end
      end
      resource :organ
      resources :detectors do
        resources :detector_logs
        resources :detector_errors
      end
      resources :caches, only:[:index, :show, :destroy]
      resources :err_summaries, only: [:index, :show, :destroy] do
        member do
          delete :clean
        end
        resources :errs, only: [:index, :show, :destroy] do
          collection do
            delete :batch_destroy
          end
          member do
            delete :clean_other
          end
        end
      end
      resources :err_bots
      resources :csps, only: [:index, :show, :destroy]
      resources :states
      resources :infos
      resources :cache_lists
      resources :inbound_emails
      resources :attachments, only: [:index, :show, :destroy] do
        collection do
          get :garbled
        end
        member do
          delete :delete
        end
      end
      resources :blobs, only: [:index, :show, :new, :create, :destroy] do
        collection do
          get :unattached
        end
      end
      resources :blob_defaults do
        collection do
          match :add, via: [:get, :post]
          post :sync
        end
      end
      resources :acme_servicers
      resources :acme_accounts do
        resources :acme_orders do
          member do
            patch :order
            patch :verify
            patch :cert
          end
        end
        resources :acme_orders, only: [] do
          resources :acme_identifiers, only: [:index, :new, :create]
          resources :acme_identifiers, only: [:show, :edit, :update, :destroy]
        end
      end
      resources :ssh_keys
    end
  end
end

Rails.app.routes.append(&ActiveSupport::Ractors.shareable_proc(self: nil) do
  options '/', controller: 'com/common', action: 'cors_preflight_check'
  options '*all', controller: 'com/common', action: 'cors_preflight_check'
  get 'up', controller: 'com/application', action: 'up'
end)

Rails.app.routes.append(&ActiveSupport::Ractors.shareable_proc(self: nil) do
  match '*path' => 'com/log#not_found', via: [:get, :post]
end) if RailsCom.config.intercept_not_found
