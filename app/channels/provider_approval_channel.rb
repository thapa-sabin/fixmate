class ProviderApprovalChannel < ApplicationCable::Channel
  def subscribed
    stream_from "provider_approval_#{params[:user_id]}"
  end

  def unsubscribed; end
end
