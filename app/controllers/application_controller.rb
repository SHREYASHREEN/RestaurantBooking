class ApplicationController < ActionController::Base
  include Pundit::Authorization

  # 1. Require login for everything BY DEFAULT
  before_action :authenticate_user!

  # 2. Fix Pundit errors (Prevents crashing if access is denied)
  rescue_from Pundit::NotAuthorizedError, with: :user_not_authorized

  private

  def user_not_authorized
    flash[:alert] = "Access Denied! Admins only."
    redirect_to root_path
  end
end