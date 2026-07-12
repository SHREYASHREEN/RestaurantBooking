Rails.application.routes.draw do
  # Use standard Devise
  devise_for :users

  # Add a simple GET route for logout so it never fails
  devise_scope :user do
    get '/users/sign_out' => 'devise/sessions#destroy'
  end

  # The "User Page" (Booking Form) is the Home Page
  root "reservations#new"

  # All other actions (index for admin, create for guest)
  resources :reservations
end