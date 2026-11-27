class Appointment < ApplicationRecord
  belongs_to :physician
  belongs_to :patient

  validates :starts_at, presence: true
  # A physician cannot have two appointments at the same time
  validates :starts_at, uniqueness: { scope: :physician_id, message: "is already taken" }
end
