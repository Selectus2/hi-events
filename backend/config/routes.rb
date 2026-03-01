Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  # Sidekiq Web UI (protect in production)
  require "sidekiq/web"
  mount Sidekiq::Web => "/sidekiq"

  # ─── Authenticated API ────────────────────────────────────────────────────
  namespace :api do
    namespace :v1 do
      # Auth
      namespace :auth do
        post   "login",                                    to: "sessions#create"
        delete "logout",                                   to: "sessions#destroy"
        post   "register",                                 to: "registrations#create"
        post   "forgot-password",                          to: "passwords#create"
        get    "reset-password/:token",                    to: "passwords#edit"
        post   "reset-password/:token",                    to: "passwords#update"
        get    "invitation/:token",                        to: "invitations#show"
        post   "invitation/:token",                        to: "invitations#accept"
      end

      # Current user
      get  "users/me", to: "users#me"
      put  "users/me", to: "users#update_me"

      # Users
      resources :users, only: %i[index show create update] do
        member do
          post   "invitation",                             to: "users#resend_invitation"
          delete "invitation",                             to: "users#delete_invitation"
          post   "email-change/:token",                    to: "users#confirm_email_change"
          delete "email-change",                           to: "users#cancel_email_change"
          post   "confirm-email/:token",                   to: "users#confirm_email"
          post   "resend-email-confirmation",              to: "users#resend_email_confirmation"
        end
      end

      # Accounts
      resources :accounts, only: %i[show update] do
        member do
          post "stripe/connect",                          to: "accounts#stripe_connect"
        end
        resources :taxes_and_fees, path: "taxes-and-fees"
      end

      # Organizers
      resources :organizers do
        member do
          get "events",                                    to: "organizers#events"
        end
      end

      # Events
      resources :events do
        member do
          put  "status",                                   to: "events#update_status"
          post "duplicate",                                to: "events#duplicate"
          get  "stats",                                    to: "events#stats"
          get  "check_in_stats",                           to: "events#check_in_stats"
        end

        # Product categories
        resources :product_categories, path: "product-categories"

        # Products
        resources :products do
          collection do
            post "sort",                                   to: "products#sort"
          end
        end

        # Attendees
        resources :attendees do
          collection do
            post "export",                                 to: "attendees#export"
          end
          member do
            post "resend-ticket",                          to: "attendees#resend_ticket"
            post "check_in",                               to: "attendees#check_in"
          end
        end

        # Orders
        resources :orders do
          collection do
            post "export",                                 to: "orders#export"
          end
          member do
            post "message",                                to: "orders#message"
            post "refund",                                 to: "orders#refund"
            post "resend_confirmation",                    to: "orders#resend_confirmation"
            post "cancel",                                 to: "orders#cancel"
            post "mark-as-paid",                           to: "orders#mark_as_paid"
            get  "invoice",                                to: "orders#invoice"
          end
        end

        # Questions
        resources :questions do
          collection do
            post "sort",                                   to: "questions#sort"
            post "export",                                 to: "questions#export"
            match "answers/export", via: %i[get post],    to: "question_answers#export"
          end
          member do
            get "answers",                                 to: "question_answers#index"
            put "answers/:answer_id",                      to: "question_answers#update"
          end
        end

        # Promo codes
        resources :promo_codes, path: "promo-codes"

        # Messages
        resources :messages, only: %i[index create]

        # Event settings
        resource  :settings, controller: "event_settings", only: %i[show update] do
          patch "/",                                       to: "event_settings#update"
        end

        # Check-in lists
        resources :check_in_lists, path: "check-in-lists"

        # Capacity assignments
        resources :capacity_assignments, path: "capacity-assignments"

        # Webhooks
        resources :webhooks do
          member do
            get "logs",                                    to: "webhook_logs#index"
          end
        end

        # Images
        resources :images, only: %i[index create destroy]

        # Reports
        get "reports/:report_type",                        to: "reports#show"
      end

      # Standalone images
      resources :images, only: [:create]
    end
  end

  # ─── Public (unauthenticated) API ────────────────────────────────────────
  namespace :public do
    namespace :v1 do
      # Events
      get  "events/:event_id",                             to: "events#show"

      # Organizers
      get  "organizers/:organizer_id",                     to: "organizers#show"
      get  "organizers/:organizer_id/events",              to: "organizers#events"

      # Products
      get  "events/:event_id/products",                    to: "products#index"

      # Questions
      get  "events/:event_id/questions",                   to: "questions#index"

      # Orders (checkout flow)
      post "events/:event_id/order",                       to: "orders#create"
      put  "events/:event_id/order/:short_id",             to: "orders#complete"
      get  "events/:event_id/order/:short_id",             to: "orders#show"
      post "events/:event_id/order/:short_id/await-offline-payment", to: "orders#await_offline_payment"
      get  "events/:event_id/order/:short_id/invoice",     to: "orders#invoice"

      # Stripe
      post "events/:event_id/order/:short_id/stripe/payment_intent", to: "stripe_payments#create"
      get  "events/:event_id/order/:short_id/stripe/payment_intent", to: "stripe_payments#show"

      # Attendees
      get  "events/:event_id/attendees/:short_id",         to: "attendees#show"

      # Promo codes
      get  "events/:event_id/promo-codes/:code",           to: "promo_codes#show"

      # Check-in lists
      get  "check-in-lists/:short_id",                     to: "check_in_lists#show"
      get  "check-in-lists/:short_id/attendees",           to: "check_in_lists#attendees"
      get  "check-in-lists/:short_id/attendees/:public_id", to: "check_in_lists#attendee"
      post "check-in-lists/:short_id/check-ins",           to: "check_in_lists#check_in"
      delete "check-in-lists/:short_id/check-ins/:check_in_id", to: "check_in_lists#undo_check_in"

      # Stripe webhook receiver
      post "webhooks/stripe",                              to: "stripe_webhooks#receive"
    end
  end
end
