class UsersController < ApplicationController
  skip_before_action :verify_authenticity_token
  def create
    user = User.create!(user_params)
    render json: { id: user.id, email: user.email }, status: :created
  end

  private

  def user_params
    params.require(:user).permit(:email, :name)
  end
end
