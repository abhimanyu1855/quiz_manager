class QuizzesController < ApplicationController
  def index
    @quizzes = Quiz.published.includes(:questions).order(created_at: :desc)
  end

  def show
    @quiz = Quiz.published.includes(questions: :options).find(params[:id])
    @questions = @quiz.questions.ordered
  end
end

