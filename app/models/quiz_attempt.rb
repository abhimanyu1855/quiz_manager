class QuizAttempt < ApplicationRecord
  belongs_to :quiz
  belongs_to :user
  has_many :answers, dependent: :destroy

  accepts_nested_attributes_for :answers

  def calculate_score!
    correct_count = answers.where(is_correct: true).count
    update!(
      score: correct_count,
      total_questions: answers.count,
      completed_at: Time.current
    )
  end

  def percentage
    return 0 if total_questions.nil? || total_questions.zero?
    ((score.to_f / total_questions) * 100).round
  end

  def completed?
    completed_at.present?
  end
end
