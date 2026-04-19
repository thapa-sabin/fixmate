class ServiceProvidersController < ApplicationController
  before_action :authenticate_user!, except: [:index, :show]
  before_action :set_service_provider, only: [:edit, :update]
  before_action :authorize_service_provider!, only: [:edit, :update]

  def show
    @service_provider = ServiceProvider.find(params[:id])
  end

  def index
    @categories = Category.all

    if params[:category].present?
      @service_providers = ServiceProvider.approved
                                          .includes(:user, :category)
                                          .where(category_id: params[:category])
    else
      @service_providers = ServiceProvider.approved.includes(:user, :category)
    end
  end

  def edit
  end

  def update
    if @service_provider.update(service_provider_params)
      redirect_to service_provider_path(@service_provider), notice: "Profile successfully updated."
    else
      render :edit
    end
  end

  private

  def set_service_provider
    @service_provider = current_user.service_provider
  end

  def authorize_service_provider!
    redirect_to root_path, alert: "You are not authorized to perform this action." unless @service_provider
  end

  def service_provider_params
    params.require(:service_provider).permit(:bio, :location, :pricing, :category_id)
  end
end
