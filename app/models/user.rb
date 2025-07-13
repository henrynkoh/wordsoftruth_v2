class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_many :input_sources, dependent: :destroy
  has_many :videos, through: :input_sources
  has_many :scripts, through: :input_sources

  validates :email, presence: true, uniqueness: true
  validates :encrypted_password, presence: true
end 