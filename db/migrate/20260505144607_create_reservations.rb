class CreateReservations < ActiveRecord::Migration[8.1]
  def change
    create_table :reservations do |t|
      t.string :guest_name
      t.datetime :start_time
      t.string :status

      t.timestamps
    end
  end
end
