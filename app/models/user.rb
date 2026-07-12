class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  # Safer version of the admin check
  def admin?
    # Check if the column exists and is true
    respond_to?(:admin) && self.admin == true
  end
end