class Category < ApplicationRecord
  has_many :service_providers
  validates :name, presence: true, uniqueness: true
end
