class PublicProfilesController < ApplicationController
  before_action :set_service_provider
  def show
    @available_slots = @service_provider.user.time_slots.where(booking_id: nil).order(:start_time)
  end

  private

  def set_service_provider
    @service_provider = ServiceProvider.find_by!(user_id: params[:id])
    unless @service_provider
      redirect_to root_path, alert: "Public Profile not found"
    end
  end

end
