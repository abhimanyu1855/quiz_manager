class UserDashboardController < ApplicationController
  before_action :require_login

  def index
    @attempts = current_user.quiz_attempts
                            .includes(:quiz, :answers)
                            .order(created_at: :desc)
    
    @total_quizzes_taken = @attempts.count
    
    if @attempts.any?
      percentages = @attempts.map(&:percentage)
      @average_score = (percentages.sum / percentages.count.to_f).round
      @best_score = percentages.max
    else
      @average_score = 0
      @best_score = 0
    end
  end
end
