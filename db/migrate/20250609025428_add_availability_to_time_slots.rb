class AddAvailabilityToTimeSlots < ActiveRecord::Migration[7.2]
  def change
    add_reference :time_slots, :availability, null: false, foreign_key: true
  end
end
