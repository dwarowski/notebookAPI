# frozen_string_literal: true

source 'https://rubygems.org'

# Bundle edge Rails instead: gem "rails", github: "rails/rails", branch: "main"
gem 'rails', '~> 8.0.2', '>= 8.0.2.1'
# Use postgresql as the database for Active Record
gem 'pg', '~> 1.1'
# Use the Puma web server [https://github.com/puma/puma]
gem 'puma', '>= 5.0'

# Windows does not include zoneinfo files, so bundle the tzinfo-data gem
gem 'tzinfo-data', platforms: %i[windows jruby]

# Use Rack CORS for handling Cross-Origin Resource Sharing (CORS), making cross-origin Ajax possible
# gem "rack-cors"

group :development, :test do
  # See https://guides.rubyonrails.org/debugging_rails_applications.html#debugging-with-the-debug-gem
  gem 'debug', platforms: %i[mri windows], require: 'debug/prelude'

  gem 'factory_bot_rails', '~> 6.5'

  gem 'rspec-rails', '~> 8.0'

  gem 'rubocop-rails', require: false

  gem 'rubocop-rspec', require: false

  gem 'rubocop-rspec_rails', require: false

  gem 'rubocop-factory_bot', require: false
end

gem 'ostruct'

gem 'rswag', '~> 2.16'

gem 'active_model_serializers', '~> 0.10.15'

gem "bcrypt", "~> 3.1"
