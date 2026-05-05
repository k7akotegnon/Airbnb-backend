class City < ApplicationRecord
  has_many :listings
  validates :name, presence: true
  validates :zip_code, 
    presence: true, 
    uniqueness: true, 
    format: { 
      with: /\A(?:(?:\+|00)33[\s.-]{0,3}(?:\(0\)[\s.-]{0,3})?|0)[1-9](?:[\s.-]{0,3}\d{2}){4}\z/, 
      message: "please enter a valid french number"
}
end
