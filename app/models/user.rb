class User < ApplicationRecord
  has_secure_token :token
  validates :username, presence: true, uniqueness: true
end
