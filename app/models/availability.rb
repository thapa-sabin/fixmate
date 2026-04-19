class Availability < ApplicationRecord
  belongs_to :user
  has_many :time_slots, dependent: :destroy
end
