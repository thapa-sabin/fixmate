class UsersController < ApplicationController
  before_action :authenticate_user!
  before_action :set_user

  def profile
    # Show profile page
    if @user.provider?
      @service_provider = @user.service_provider
    end
  end

  def edit
    if @user.provider?
      @service_provider = @user.service_provider
    end
  end

  def update
    user_params = params.require(:user).permit(:email, :password, :password_confirmation, :profile_picture, :name)

    if @user.provider?
      service_provider_params = params.require(:service_provider).permit(:bio, :location, :pricing, :category_id)
    end

    ActiveRecord::Base.transaction do
      @user.update!(user_params)
      if @user.provider?
        @user.service_provider.update!(service_provider_params)
      end
    end

    redirect_to user_profile_path, notice: "Profile updated successfully."
  rescue ActiveRecord::RecordInvalid => e
    flash.now[:alert] = e.record.errors.full_messages.join(", ")
    render :edit, status: :unprocessable_entity
  end

  private

  def set_user
    @user = current_user
  end
end
