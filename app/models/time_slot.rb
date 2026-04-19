class TimeSlot < ApplicationRecord
  belongs_to :availability
  belongs_to :booking, optional: true
  belongs_to :user # namely, the service provider

  validates :start_time, :end_time, presence: true
  validate :valid_time_range

  def booked?
    booking.present?
  end

  private

  def valid_time_range
    if start_time && end_time && (end_time <= start_time)
      errors.add(:end_time, "must be added after start time")
    end
  end
end
