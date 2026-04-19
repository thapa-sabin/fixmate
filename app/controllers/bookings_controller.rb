class BookingsController < ApplicationController
  before_action :authenticate_user!
  before_action :ensure_client!, only: :create

  def create
    time_slot = TimeSlot.find(params[:time_slot_id])
    provider = time_slot.availability.user

    # Validation that restricts users from booking their own slots
    if provider == current_user
      redirect_to root_path, alert: "You cannot book your own availability." and return
    end

    # Make sure the time slot is available
    if time_slot.booked?
      redirect_back fallback_location: root_path, alert: "Time slot already booked." and return
    end

    booking = Booking.create(
      client: current_user,
      provider: provider,
      scheduled_at: time_slot.start_time
    )

    if booking.persisted?
      time_slot.update(booking: booking)
      redirect_to bookings_path, notice: "Your booking has been created."
    else
      redirect_to public_profile_path(provider), alert: "Booking failed: #{booking.errors.full_messages.join(', ')}"
    end
  end

  def show
    @booking = Booking.find(params[:id])

    unless [@booking.client, @booking.provider].include?(current_user)
      redirect_to root_path, alert: "You are not authorized to view this booking."
    end
  end

  def cancel
    @booking = Booking.find(params[:id])

    if @booking.cancelable? && (@booking.client == current_user || @booking.provider == current_user)
      @booking.destroy
      redirect_back fallback_location: root_path, notice: "Booking cancelled successfully."
    else
      redirect_back fallback_location: root_path, alert: "Too late to cancel or unauthorized."
    end
  end

  private

  def ensure_client!
    redirect_to root_path, alert: "Unauthorized" unless current_user.client?
  end
end
