class AppointmentsController < ApplicationController
  before_action :set_physician

  # GET /physicians/:physician_id/appointments
  def index
    # includes(:patient) loads all patients in one query (avoids N+1)
    @appointments = @physician.appointments.includes(:patient).order(:starts_at)
  end

  # POST /physicians/:physician_id/appointments(.json)
  def create
    @appointment = @physician.appointments.build(appointment_params)

    respond_to do |format|
      if @appointment.save
        format.html { redirect_to physician_path(@physician), notice: "Appointment booked." }
        format.json do
          render json: {
            appointment: @appointment.as_json(only: [:id, :starts_at, :status]),
            html: render_to_string(partial: "appointments/appointment",
                                   formats: [:html],
                                   locals: { appointment: @appointment })
          }, status: :created
        end
      else
        format.html { redirect_to physician_path(@physician), alert: @appointment.errors.full_messages.to_sentence }
        format.json { render json: { errors: @appointment.errors.full_messages }, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /physicians/:physician_id/appointments/:id
  def destroy
    @appointment = @physician.appointments.find(params[:id])
    @appointment.destroy
    redirect_to physician_path(@physician), notice: "Appointment cancelled."
  end

  private

  def set_physician
    @physician = Physician.find(params[:physician_id])
  end

  def appointment_params
    params.require(:appointment).permit(:patient_id, :starts_at)
  end
end
