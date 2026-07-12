class ReservationsController < ApplicationController
  # Allow guests to book without logging in
  skip_before_action :authenticate_user!, only: [:new, :create]

  def index
    # ONLY ADMINS SEE THIS LIST
    @reservations = Reservation.all
    authorize Reservation
  end

  def new
    @reservation = Reservation.new
    @tables = Table.all
  end

 def create
    @reservation = Reservation.new(reservation_params)
    if @reservation.save
      # 1. Success message for the user
      flash[:notice] = "Reservation successful! Your table is held."
      redirect_to root_path
    else
      # 2. This shows the "Already booked" error from the model
      @tables = Table.all
      flash.now[:alert] = @reservation.errors.full_messages.to_sentence
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    @reservation = Reservation.find(params[:id])
    authorize @reservation
    @reservation.destroy
    redirect_to reservations_path, notice: "Reservation deleted.", status: :see_other
  end

  private

  def reservation_params
    params.require(:reservation).permit(:guest_name, :table_id, :start_time, :end_time)
  end
end