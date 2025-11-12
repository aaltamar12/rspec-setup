ENV["RAILS_ENV"] ||= "test"
require File.expand_path("../config/environment", __dir__)

require "rspec/rails"
require "factory_bot_rails"
require "database_cleaner/active_record"
require "shoulda/matchers"

RSpec.configure do |config|
  config.include FactoryBot::Syntax::Methods

  config.before(:suite) { DatabaseCleaner.strategy = :transaction }
  config.around(:each) { |example| DatabaseCleaner.cleaning { example.run } }

  Shoulda::Matchers.configure do |m|
    m.integrate { |with| with.test_framework(:rspec); with.library(:rails) }
  end
end
