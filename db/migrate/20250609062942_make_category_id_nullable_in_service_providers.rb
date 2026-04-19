class MakeCategoryIdNullableInServiceProviders < ActiveRecord::Migration[7.2]
  def change
    change_column_null :service_providers, :category_id, true
  end
end
