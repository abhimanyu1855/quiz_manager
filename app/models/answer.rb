class Answer < ApplicationRecord
  belongs_to :quiz_attempt
  belongs_to :question

  before_save :evaluate_answer

  private

  def evaluate_answer
    self.is_correct = question.check_answer(response)
  end
end
