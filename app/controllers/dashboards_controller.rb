class DashboardsController < ApplicationController
  before_action :authenticate_user!

  def show
    # Showing bookings, and upcoming appointments
    if current_user.client?
      @bookings = current_user.bookings_as_client
                              .where("scheduled_at >= ?", Time.current)
                              .includes(:provider)
                              .order(:scheduled_at)

      render :client_dashboard

    elsif current_user.provider?
      @upcoming_bookings = current_user.bookings_as_provider
                                       .where("scheduled_at >= ?", Time.current)
                                       .includes(:client)
                                       .order(:scheduled_at)

      @service_profile = current_user.service_provider

      render :provider_dashboard

    else
      redirect_to root_path, alert: "Unrecognized user role."
    end
  end
end
