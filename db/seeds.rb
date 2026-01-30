# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

puts "Cleaning database..."
Flat.destroy_all

flats = [
  {
    name: "The Urban Nest",
    description: "A stylish city-center flat designed for comfort after a day of exploring.",
    img_url: "https://plus.unsplash.com/premium_photo-1676823547752-1d24e8597047?q=80&w=1740&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D"
  },
  {
    name: "Maple Street Studio",
    description: "A quiet, well-lit studio on a charming street, ideal for solo travelers or couples.",
    img_url: "https://images.unsplash.com/photo-1512918728675-ed5a9ecdebfd?q=80&w=1740&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D"
  },
  {
    name: "The Cozy Corner Flat",
    description: "A warm and inviting space with soft lighting and thoughtful touches throughout.",
    img_url: "https://images.unsplash.com/photo-1560448204-e02f11c3d0e2?q=80&w=1740&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D"
  },
  {
    name: "Skyline Retreat",
    description: "A modern apartment with sweeping city views and a calm, elevated atmosphere.",
    img_url: "https://plus.unsplash.com/premium_photo-1676321046262-4978a752fb15?q=80&w=1742&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D"
  },
  {
    name: "The Sunlit Loft",
    description: "An airy loft filled with natural light, featuring open spaces and modern decor.",
    img_url: "https://plus.unsplash.com/premium_photo-1674676471447-b893f7aefbd4?q=80&w=1740&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D"
  },
  {
    name: "Harbor View Hideaway",
    description: "A relaxing escape with beautiful water views and a breezy coastal feel.",
    img_url: "https://plus.unsplash.com/premium_photo-1676823547752-1d24e8597047?q=80&w=1740&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D"
  },
  {
    name: "The Minimalist Flat",
    description: "A clean, clutter-free apartment focused on simplicity, comfort, and functionality.",
    img_url: "https://images.unsplash.com/photo-1512918728675-ed5a9ecdebfd?q=80&w=1740&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D"
  },
  {
    name: "Willow Walk Apartment",
    description: "A peaceful home near leafy walkways, perfect for slow mornings and evening strolls.",
    img_url: "https://plus.unsplash.com/premium_photo-1676321046262-4978a752fb15?q=80&w=1742&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D"
  },
  {
    name: "CityLights Stay",
    description: "A vibrant downtown stay close to nightlife, dining, and public transport.",
    img_url: "https://plus.unsplash.com/premium_photo-1676321046262-4978a752fb15?q=80&w=1742&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D"
  },
  {
    name: "The Weekend Nook",
    description: "A compact and cozy flat made for short stays and easy getaways.",
    img_url: "https://plus.unsplash.com/premium_photo-1674676471447-b893f7aefbd4?q=80&w=1740&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D"
  }
]

puts "Creating flats..."
flats.each do |flat|
  Flat.create!(
    name: flat[:name],
    address: Faker::Address.full_address,
    description: flat[:description],
    price_per_night: rand(30..100),
    number_of_guests: rand(1..5),
    img_url: flat[:img_url]
  )
  puts "Created #{flat[:name]}"
end

puts "Finished! Created #{Flat.count} flats."
