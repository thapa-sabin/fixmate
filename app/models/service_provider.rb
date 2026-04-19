class ServiceProvider < ApplicationRecord
  belongs_to :user
  belongs_to :category, optional: true
  has_many :availabilities, dependent: :destroy
  after_update_commit :broadcast_approval, if: :saved_change_to_approved?

  # Active Storage
  has_one_attached :profile_picture

  scope :approved, -> { where(approved: true) }

  def approved?
    approved
  end

  def broadcast_approval
    return unless approved?
    return unless user_id.present?

    # Push notification with ActionCable
    ActionCable.server.broadcast(
      "provider_approval_#{user_id}",
      { message: "Your profile has been approved!" }
    )

    # Send approval email
    ProviderMailer.approval_email(self).deliver_later
  end
end
