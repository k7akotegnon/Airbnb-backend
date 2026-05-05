class User < ApplicationRecord
  # Relations
  has_many :reservations, foreign_key: 'guest_id', class_name: "Reservation"
  has_many :listings, foreign_key: 'admin_id', class_name: "Listing"

  # Validations
  validates :email, 
    presence: true, 
    uniqueness: true, 
    format: { with: /\A[^@\s]+@([^@\s]+\.)+[^@\s]+\z/, message: "email adress please" }
  validates :phone_number,
    presence: true,
    format: { with: /\A(?:(?:\+|00)33[\s.-]{0,3}(?:\(0\)[\s.-]{0,3})?|0)[13-21](?:[\s.-]{0,3}[\d]{2}){4}\z/, message: "please enter a valid french number" }
end
