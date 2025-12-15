class Option < ApplicationRecord
  belongs_to :question

  validates :content, presence: true

  before_create :set_position

  scope :ordered, -> { order(:position) }

  private

  def set_position
    self.position ||= (question.options.maximum(:position) || 0) + 1
  end
end
