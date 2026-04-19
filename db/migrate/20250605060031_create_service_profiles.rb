class CreateServiceProfiles < ActiveRecord::Migration[7.2]
  def change
    create_table :service_profiles do |t|
      t.references :user, null: false, foreign_key: true
      t.references :category, null: false, foreign_key: true
      t.string :bio
      t.string :location
      t.decimal :pricing

      t.timestamps
    end
  end
end
