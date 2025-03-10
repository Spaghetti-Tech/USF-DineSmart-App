class User < ApplicationRecord
    has_secure_password  # Enables bcrypt password encryption
    validates :email, presence: true, uniqueness: true
  end
  