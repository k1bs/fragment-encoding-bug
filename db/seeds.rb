# Seed data for development

isp_names = [
  "CyberLink Online",
  "NetSurf America",
  "CompuNet Express",
  "Digital Highway",
  "MegaByte Online Services"
]

puts "Creating providers..."
isp_names.each do |name|
  Provider.find_or_create_by!(name: name)
end
puts "Created #{Provider.count} providers"

puts "Creating addresses..."
5.times do
  Address.create!(
    line_one: Faker::Address.street_address,
    line_two: [Faker::Address.secondary_address, nil].sample,
    city: Faker::Address.city,
    state: Faker::Address.state_abbr,
    zip: Faker::Address.zip_code
  )
end
puts "Created #{Address.count} addresses"
