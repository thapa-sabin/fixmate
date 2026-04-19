# Reset categories
Category.destroy_all
plumber_category = Category.find_or_create_by!(name: "Plumber")

# Load default profile image path
default_image_path = Rails.root.join("app/assets/images/default_profile.png")

# Helper to attach default profile picture if none exists
def attach_default_profile_picture(user, default_image_path)
  return if user.profile_picture.attached?

  user.profile_picture.attach(
    io: File.open(default_image_path),
    filename: "default_profile.png",
    content_type: "image/png"
  )
end

# Create example client user
client_user = User.find_or_initialize_by(email: "client@example.com")
client_user.update!(
  password: "password123",
  password_confirmation: "password123",
  role: "client",
  name: "Client User"
)
attach_default_profile_picture(client_user, default_image_path)

# Create example provider user
provider_user = User.find_or_initialize_by(email: "provider@example.com")
provider_user.update!(
  password: "password123",
  password_confirmation: "password123",
  role: "provider",
  name: "Provider User"
)
attach_default_profile_picture(provider_user, default_image_path)

# Create associated service provider profile
service_provider = ServiceProvider.find_or_initialize_by(user: provider_user)
service_provider.update!(
  category: plumber_category,
  bio: "Skilled plumber with a decade of experience in residential and commercial services.",
  location: "Kathmandu",
  pricing: 1500.00,
  approved: true
)

# Create an example admin user
admin_user = User.find_or_initialize_by(email: "admin@example.com")
admin_user.update!(
  password: "password123",
  password_confirmation: "password123",
  role: "admin",
  name: "Admin User"
)
attach_default_profile_picture(admin_user, default_image_path)

puts "Seeded client, provider, and admin users along with a plumber category and profile pictures."
