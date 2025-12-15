class SessionsController < ApplicationController
  def new
    redirect_to root_path, notice: 'You are already logged in.' if logged_in?
  end

  def create
    user = User.find_by(email: params[:email]&.downcase)
    
    if user&.authenticate(params[:password])
      session[:user_id] = user.id
      
      if user.admin?
        redirect_to admin_quizzes_path, notice: "Welcome back, #{user.name}!"
      else
        redirect_to quizzes_path, notice: "Welcome back, #{user.name}!"
      end
    else
      flash.now[:alert] = 'Invalid email or password'
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    session[:user_id] = nil
    redirect_to root_path, notice: 'You have been logged out.'
  end
end

