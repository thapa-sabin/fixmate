class AvailabilitiesController < ApplicationController
  before_action :authenticate_user!
  before_action :ensure_provider!
  before_action :set_availability, only: [:edit, :update, :destroy]

  def index
    @availabilities = current_user.availabilities.order(start_time: :asc)
  end

  def new
    @availability = Availability.new
  end

  def create
    # Adding validations
    if params[:availability][:start_time].blank? || params[:availability][:end_time].blank?
      redirect_to new_availability_path, alert: "Start and end times cannot be blank." and return
    end

    start_time = Time.zone.parse(params[:availability][:start_time]) rescue nil
    end_time = Time.zone.parse(params[:availability][:end_time]) rescue nil

    if start_time.nil? || end_time.nil? || start_time >= end_time
      redirect_to new_availability_path, alert: "Please enter valid start and end times with end after start." and return
    end

    # Create availability directly through current_user
    availability = current_user.availabilities.create(start_time: start_time, end_time: end_time)

    unless availability.persisted?
      flash[:alert] = "Failed to create availability: #{availability.errors.full_messages.join(', ')}"
      redirect_to new_availability_path and return
    end

    # Split the availability into hourly time slots
    slot_start = start_time
    while slot_start < end_time
      availability.time_slots.create!(
        user: current_user,
        start_time: slot_start,
        end_time: slot_start + 1.hour
      )
      slot_start += 1.hour
    end

    redirect_to availabilities_path, notice: "Availability created with #{availability.time_slots.count} time slots."
  end

  def edit; end

  def update
    if @availability.update(availability_params)
      redirect_to availabilities_path, notice: "Availability updated."
    else
      render :edit, alert: "Availability update failed."
    end
  end

  def destroy
    @availability = current_user.availabilities.find(params[:id])
    @availability.destroy
    redirect_to edit_service_provider_path(current_user.service_provider), notice: "Availability deleted."  end

  private

  def set_availability
    @availability = current_user.availabilities.find(params[:id])
  end

  def availability_params
    params.require(:availability).permit(:start_time, :end_time)
  end

  def ensure_provider!
    redirect_to root_path, alert: "Unauthorized" unless current_user.provider?
  end
end
