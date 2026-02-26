class RegistrationsController < ApplicationController
  allow_unauthenticated_access
  skip_forgery_protection

  REGISTRATION_TOKEN = ENV.fetch("REGISTRATION_TOKEN", "hackaton-tracker-2026")

  def create
    unless params[:token] == REGISTRATION_TOKEN
      return render json: { error: "Invalid registration token" }, status: :unauthorized
    end

    user = User.new(
      email_address: params[:email_address],
      password: params[:password],
      password_confirmation: params[:password]
    )

    if user.save
      render json: { id: user.id, email: user.email_address, status: "created" }, status: :created
    else
      render json: { errors: user.errors.full_messages }, status: :unprocessable_entity
    end
  end
end
