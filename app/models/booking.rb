class Booking < ApplicationRecord
  belongs_to :client, class_name: "User"
  belongs_to :provider, class_name: "User"
  has_one :review

  enum :status, {
    scheduled: 0,
    cancelled_by_client: 1,
    cancelled_by_provider: 2
  }

  def cancelable?
    Time.current < (scheduled_at - 12.hours)
  end
end
