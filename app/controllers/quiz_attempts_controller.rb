class QuizAttemptsController < ApplicationController
  before_action :require_login

  def create
    @quiz = Quiz.published.find(params[:quiz_id])
    @attempt = @quiz.quiz_attempts.build(user: current_user)

    # Process answers from params
    answers_params = params[:answers] || {}
    
    @quiz.questions.each do |question|
      response = answers_params[question.id.to_s]
      @attempt.answers.build(
        question: question,
        response: response
      )
    end

    if @attempt.save
      @attempt.calculate_score!
      redirect_to quiz_attempt_path(@quiz, @attempt)
    else
      redirect_to quiz_path(@quiz), alert: 'There was an error submitting your quiz.'
    end
  end

  def show
    @quiz = Quiz.find(params[:quiz_id])
    @attempt = @quiz.quiz_attempts.find(params[:id])
    
    # Only allow users to see their own attempts (or admins to see all)
    unless @attempt.user == current_user || admin?
      redirect_to quizzes_path, alert: 'Access denied.'
      return
    end
    
    @answers = @attempt.answers.includes(:question)
  end
end
