class Review < ApplicationRecord
  belongs_to :booking
  belongs_to :client, class_name: "User"
  belongs_to :service_profile

  validates :rating, :comment, presence: true
end
