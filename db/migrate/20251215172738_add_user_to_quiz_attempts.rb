class AddUserToQuizAttempts < ActiveRecord::Migration[8.1]
  def change
    add_reference :quiz_attempts, :user, null: false, foreign_key: true
  end
end
