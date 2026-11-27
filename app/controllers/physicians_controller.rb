class PhysiciansController < ApplicationController
  def index
    @physicians = Physician.order(:name)
  end

  # The physician's page: free slots with Book buttons, plus the appointment list
  def show
    @physician = Physician.find(params[:id])
    @day = Physician.next_clinic_day
    @slots = @physician.slots_on(@day)
    @patients = Patient.order(:name)
    # includes(:patient) loads all patients in one query (avoids N+1)
    @appointments = @physician.appointments.includes(:patient).order(:starts_at)
  end
end
