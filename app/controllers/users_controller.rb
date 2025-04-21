class UsersController < ApplicationController
  before_action :authenticate_user!, only: [ :show ] # Ensure user is logged in

  def show
    @user = User.find(params[:id])
    # Add authorization check later if needed (e.g., can user A view user B's profile?)
  end
end
