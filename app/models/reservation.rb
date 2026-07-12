class Reservation < ApplicationRecord
  # Relationships
  belongs_to :table

  # Basic Validations
  validates :guest_name, presence: true
  validates :start_time, presence: true
  validates :table_id, presence: true

  # Custom Validation for Double Booking
  validate :table_availability

  private

  def table_availability
    return if start_time.blank? || table_id.blank?

    # This looks for any EXISTING reservation for the SAME table 
    # that starts at the EXACT same time.
    overlapping_reservations = Reservation.where(table_id: table_id)
                                          .where(start_time: start_time)

    # If we are editing an existing reservation, don't count itself as a conflict
    overlapping_reservations = overlapping_reservations.where.not(id: id) if id.present?

    if overlapping_reservations.exists?
      errors.add(:base, "Sorry, this table is already booked for this specific date and time. Please choose another slot.")
    end
  end
end