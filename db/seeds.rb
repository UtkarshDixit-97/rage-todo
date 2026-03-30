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
# Create group
group = Group.create!(name: "New Year's resolutions")

# Create item associated with group
group.items.create!(
  content: "Build fast APIs with Rage",
  created_at: Time.now.beginning_of_year
)
