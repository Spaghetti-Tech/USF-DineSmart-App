class User < ApplicationRecord
  devise :two_factor_authenticatable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable, :confirmable,
         :jwt_authenticatable, jwt_revocation_strategy: self

  include Devise::JWT::RevocationStrategies::JTIMatcher

  # Generate a unique JTI for each user
  before_validation :initialize_jti, on: :create

  def initialize_jti
    self.jti ||= SecureRandom.uuid
  end
end