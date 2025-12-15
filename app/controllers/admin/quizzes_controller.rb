module Admin
  class QuizzesController < ApplicationController
    before_action :require_admin
    before_action :set_quiz, only: [:show, :edit, :update, :destroy, :toggle_publish]

    def index
      @quizzes = Quiz.includes(:questions).order(created_at: :desc)
    end

    def show
    end

    def new
      @quiz = Quiz.new
      @quiz.questions.build.options.build
    end

    def create
      @quiz = Quiz.new(quiz_params)
      if @quiz.save
        redirect_to admin_quiz_path(@quiz), notice: 'Quiz was successfully created.'
      else
        render :new, status: :unprocessable_entity
      end
    end

    def edit
    end

    def update
      if @quiz.update(quiz_params)
        redirect_to admin_quiz_path(@quiz), notice: 'Quiz was successfully updated.'
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      @quiz.destroy
      redirect_to admin_quizzes_path, notice: 'Quiz was successfully deleted.'
    end

    def toggle_publish
      @quiz.update(published: !@quiz.published)
      status = @quiz.published ? 'published' : 'unpublished'
      redirect_to admin_quizzes_path, notice: "Quiz was #{status}."
    end

    private

    def set_quiz
      @quiz = Quiz.find(params[:id])
    end

    def quiz_params
      params.require(:quiz).permit(
        :title,
        :description,
        :published,
        questions_attributes: [
          :id,
          :content,
          :question_type,
          :correct_answer,
          :position,
          :_destroy,
          options_attributes: [:id, :content, :position, :_destroy]
        ]
      )
    end
  end
end
