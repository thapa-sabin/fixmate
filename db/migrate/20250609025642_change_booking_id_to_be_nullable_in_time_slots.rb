class ChangeBookingIdToBeNullableInTimeSlots < ActiveRecord::Migration[7.2]
  def change
    change_column_null :time_slots, :booking_id, true
  end
end
