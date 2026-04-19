class AddApprovedToServiceProviders < ActiveRecord::Migration[7.2]
  def change
    add_column :service_providers, :approved, :boolean
  end
end
