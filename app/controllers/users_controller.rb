class UsersController < ApplicationController

  before_action :set_user, only: [:next_course]

  def next_course
  end

  private

  def set_user
    @user = User.find(params[:id])
  end
end
