class User < ApplicationRecord
  has_secure_password
  
  has_many :quotes, dependent: :destroy

  validates :fname, :lname, :email, :status, presence: true
  validates :email, uniqueness: true
end
