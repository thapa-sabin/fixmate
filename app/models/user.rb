class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable
  after_create :create_service_provider_profile, if: :provider?

  enum role: { client: 0, provider: 1, admin: 2 }
  has_many :bookings_as_client, class_name: "Booking", foreign_key: "client_id"
  has_many :bookings_as_provider, class_name: "Booking", foreign_key: "provider_id"
  has_one :service_provider, dependent: :destroy
  has_many :availabilities, dependent: :destroy
  has_many :reviews
  has_many :time_slots, dependent: :destroy

  # Active Storage
  has_one_attached :profile_picture

  def provider?
    role == "provider"
  end

  private

  def create_service_provider_profile
    ServiceProvider.create(user: self) # Making the category optional to show the "my profile" button
  end
end
