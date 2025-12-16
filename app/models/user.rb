class User < ApplicationRecord
  has_secure_password
  has_many :sessions, dependent: :destroy

  normalizes :email_address, with: ->(e) { e.strip.downcase }

  validates :email_address,
    presence: true,
    uniqueness: { case_sensitive: false },
    format: { with: URI::MailTo::EMAIL_REGEXP, message: "must be a valid email address" }

  validates :password,
    presence: true,
    length: { minimum: 8, message: "must be at least 8 characters" },
    on: :create

  validates :password,
    length: { minimum: 8, message: "must be at least 8 characters" },
    allow_blank: true,
    on: :update
end
