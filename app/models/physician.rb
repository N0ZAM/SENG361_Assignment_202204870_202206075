class Physician < ApplicationRecord
  has_many :appointments, dependent: :destroy
  has_many :patients, through: :appointments

  # Clinic slots: one appointment per hour, 09:00 to 14:00
  SLOT_HOURS = (9..14)

  # Next working day (the clinic is closed on Friday and Saturday)
  def self.next_clinic_day(from = Date.current)
    day = from + 1
    day += 1 while day.friday? || day.saturday?
    day
  end

  # Every slot on the given day, marked free or taken
  def slots_on(day)
    taken = appointments.where(starts_at: day.all_day).pluck(:starts_at).map(&:to_i)

    SLOT_HOURS.map do |hour|
      time = Time.zone.local(day.year, day.month, day.day, hour)
      { starts_at: time, free: !taken.include?(time.to_i) }
    end
  end
end
