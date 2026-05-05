# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

require 'faker'

# 1. Nettoyage de la base de données
# L'ordre est important à cause des relations (on détruit d'abord les enfants)
Reservation.destroy_all
Listing.destroy_all
City.destroy_all
User.destroy_all

# 2. Création des Villes
10.times do
  City.create!(
    name: Faker::Address.city,
    zip_code: "7500#{rand(1..9)}" # Format simplifié pour le zip_code
  )
end

# 3. Création des Utilisateurs (Admins et Guests)
20.times do
  User.create!(
    email: Faker::Internet.unique.email,
    phone_number: "06#{rand(10000000..99999999)}",
    description: Faker::Lorem.paragraph(sentence_count: 3)
  )
end

# 4. Création des Listings (Logements)
50.times do
  Listing.create!(
    available_beds: rand(1..5),
    price: rand(30..200),
    description: Faker::Lorem.paragraph_by_chars(number: 150), # Doit faire plus de 140 chars pour la validation
    has_wifi: [true, false].sample,
    welcome_message: "Bienvenue dans mon logement !",
    city: City.all.sample,
    admin: User.all.sample
  )
end

# 5. Création des Réservations
100.times do
  start = Faker::Time.between(from: DateTime.now, to: 1.month.from_now)
  Reservation.create!(
    start_date: start,
    end_date: start + rand(1..5).days,
    guest: User.all.sample,
    listing: Listing.all.sample
  )
end

puts "La base de données a été peuplée avec succès !"
