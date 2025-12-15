class UsersController < ApplicationController
  def new
    redirect_to root_path, notice: 'You are already logged in.' if logged_in?
    @user = User.new
  end

  def create
    @user = User.new(user_params)
    @user.role = 'user' # Default role for registration
    
    if @user.save
      session[:user_id] = @user.id
      redirect_to quizzes_path, notice: "Welcome to Quiz Manager, #{@user.name}!"
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def user_params
    params.require(:user).permit(:name, :email, :password, :password_confirmation)
  end
end

