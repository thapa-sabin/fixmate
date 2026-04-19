class CreateReviews < ActiveRecord::Migration[7.2]
  def change
    create_table :reviews do |t|
      t.references :booking, null: false, foreign_key: true
      t.references :client, null: false, foreign_key: { to_table: :users }
      t.integer :rating
      t.string :comment

      t.timestamps
    end
  end
end
