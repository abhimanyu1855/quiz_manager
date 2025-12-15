class User < ApplicationRecord
  has_secure_password

  has_many :quiz_attempts, dependent: :destroy

  validates :name, presence: true
  validates :email, presence: true, uniqueness: { case_sensitive: false }, 
                    format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :password, length: { minimum: 6 }, on: :create
  validates :role, presence: true, inclusion: { in: %w[admin user] }

  before_save :downcase_email

  ROLES = {
    'admin' => 'Administrator',
    'user' => 'User'
  }.freeze

  def admin?
    role == 'admin'
  end

  def regular_user?
    role == 'user'
  end

  def role_label
    ROLES[role] || role
  end

  private

  def downcase_email
    self.email = email.downcase
  end
end
