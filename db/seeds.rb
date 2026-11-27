Appointment.destroy_all
Patient.destroy_all
Physician.destroy_all

meshary = Physician.create!(name: "Dr. Meshary Al-Ghofili")
Physician.create!(name: "Dr. Turki Al-Subaie")
Physician.create!(name: "Dr. Raghad Al-Sabhan")

hanouf = Patient.create!(name: "Hanouf Al-Shammari", email: "hanouf.alshammari@example.com")
Patient.create!(name: "Rahaf Al-Shammari", email: "rahaf.alshammari@example.com")
Patient.create!(name: "Faisal Al-Dossari", email: "faisal.aldossari@example.com")

# One booked slot so the physician page shows both free and taken slots
day = Physician.next_clinic_day
meshary.appointments.create!(patient: hanouf,
                             starts_at: Time.zone.local(day.year, day.month, day.day, 10))

puts "Seeded #{Physician.count} physicians, #{Patient.count} patients, #{Appointment.count} appointment."
