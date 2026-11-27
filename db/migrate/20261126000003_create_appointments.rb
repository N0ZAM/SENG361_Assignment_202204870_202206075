class CreateAppointments < ActiveRecord::Migration[7.2]
  def change
    create_table :appointments do |t|
      t.references :physician, null: false, foreign_key: true
      t.references :patient, null: false, foreign_key: true
      t.datetime :starts_at, null: false
      t.string :status, null: false, default: "booked"

      t.timestamps
    end
    # Backs up the model validation: one physician, one appointment per start time
    add_index :appointments, [:physician_id, :starts_at], unique: true
  end
end
