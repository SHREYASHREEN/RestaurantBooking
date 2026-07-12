class ReservationPolicy < ApplicationPolicy
  def index?
    user.present? && user.admin?
  end

  def new?
    true
  end

  def create?
    true
  end

  def destroy?
    user.present? && user.admin?
  end
end