class CreateBookings < ActiveRecord::Migration[7.2]
  def change
    create_table :bookings do |t|
      t.references :client, null: false, foreign_key: { to_table: :users }
      t.references :provider, null: false, foreign_key: { to_table: :users }
      t.datetime :scheduled_at, null: false
      t.integer :status, default: 0

      t.timestamps
    end
  end
end
