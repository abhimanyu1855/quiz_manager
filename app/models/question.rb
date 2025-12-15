class Question < ApplicationRecord
  belongs_to :quiz
  has_many :options, dependent: :destroy
  has_many :answers, dependent: :destroy

  accepts_nested_attributes_for :options, allow_destroy: true, reject_if: :all_blank

  validates :content, presence: true
  validates :question_type, presence: true, inclusion: { in: %w[mcq true_false text] }

  before_create :set_position

  scope :ordered, -> { order(:position) }

  TYPES = {
    'mcq' => 'Multiple Choice',
    'true_false' => 'True/False',
    'text' => 'Text Answer'
  }.freeze

  def type_label
    TYPES[question_type] || question_type
  end

  def check_answer(response)
    return false if response.blank?
    
    case question_type
    when 'mcq', 'true_false'
      correct_answer.to_s.strip.downcase == response.to_s.strip.downcase
    when 'text'
      correct_answer.to_s.strip.downcase == response.to_s.strip.downcase
    else
      false
    end
  end

  private

  def set_position
    self.position ||= (quiz.questions.maximum(:position) || 0) + 1
  end
end
