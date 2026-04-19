class AddUserIdToTimeSlots < ActiveRecord::Migration[7.2]
  def change
    add_reference :time_slots, :user, null: false, foreign_key: true
  end
end
