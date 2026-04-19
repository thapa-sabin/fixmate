class ServiceProfile < ApplicationRecord
  belongs_to :user
  belongs_to :category
end
