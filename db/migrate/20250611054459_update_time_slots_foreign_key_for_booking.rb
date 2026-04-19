class UpdateTimeSlotsForeignKeyForBooking < ActiveRecord::Migration[7.2]
  def change
    # Removing the old fk
    remove_foreign_key :time_slots, :bookings

    add_foreign_key :time_slots, :bookings, on_delete: :cascade
  end
end
