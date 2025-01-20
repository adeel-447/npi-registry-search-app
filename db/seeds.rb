require 'faker'
require 'factory_bot_rails'

include FactoryBot::Syntax::Methods

puts "Starting database seeding..."

ActiveRecord::Base.transaction do
  puts "Creating providers..."
  FactoryBot.create_list(:provider, 20)
  puts "Successfully created 20 providers."
end

puts "Seeding completed successfully!"