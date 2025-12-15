module Admin
  class DashboardController < ApplicationController
    before_action :require_admin

    def index
      @total_quizzes = Quiz.count
      @published_quizzes = Quiz.published.count
      @total_users = User.where(role: 'user').count
      @total_attempts = QuizAttempt.count
      
      @recent_attempts = QuizAttempt.includes(:user, :quiz)
                                    .order(created_at: :desc)
                                    .limit(20)
      
      @quiz_stats = Quiz.published.map do |quiz|
        attempts = quiz.quiz_attempts
        {
          quiz: quiz,
          attempts_count: attempts.count,
          avg_score: attempts.any? ? (attempts.average(:score).to_f / (attempts.first&.total_questions || 1) * 100).round : 0
        }
      end
    end
  end
end

