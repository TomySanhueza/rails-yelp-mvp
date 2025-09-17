# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
# db/seeds.rb

puts "🌱 Limpiando base de datos..."
Restaurant.destroy_all

puts "🍽️ Creando restaurantes..."
Restaurant.create!(
  name: "Pizza Napoli",
  address: "Calle Roma 123, Madrid",
  phone_number: "910123456",
  category: "italian"
)

Restaurant.create!(
  name: "Sushi Master",
  address: "Avenida Asia 45, Madrid",
  phone_number: "910654321",
  category: "japanese"
)

Restaurant.create!(
  name: "Le Gourmet",
  address: "Rue de Paris 12, Madrid",
  phone_number: "911223344",
  category: "french"
)

Restaurant.create!(
  name: "El Buen Taco",
  address: "Calle México 99, Madrid",
  phone_number: "912334455",
  category: "belgian"
)

Restaurant.create!(
  name: "Wok Express",
  address: "Calle China 77, Madrid",
  phone_number: "913445566",
  category: "chinese"
)

puts "✅ ¡Listo! Se crearon #{Restaurant.count} restaurantes."
