class AddServiceProfileToReviews < ActiveRecord::Migration[7.2]
  def change
    add_reference :reviews, :service_profile, null: false, foreign_key: true
  end
end
