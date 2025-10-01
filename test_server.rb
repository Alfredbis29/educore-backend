#!/usr/bin/env ruby

puts "🚀 Educore Backend - School Management System"
puts "=" * 50
puts ""

# Check Ruby version
puts "✅ Ruby Version: #{RUBY_VERSION}"
puts "✅ Rails Version: #{Rails.version}" if defined?(Rails)
puts ""

# Check if we can load the application
begin
  require 'rails'
  require './config/application'
  puts "✅ Rails application loaded successfully!"
  puts "✅ API-only mode: #{Rails.application.config.api_only}"
  puts ""
  
  # Show available routes
  puts "📋 Available API Routes:"
  puts "-" * 30
  Rails.application.routes.routes.each do |route|
    method = route.verb
    path = route.path.spec.to_s
    puts "#{method.ljust(6)} #{path}"
  end
  
  puts ""
  puts "🌐 Server Configuration:"
  puts "- Host: 0.0.0.0"
  puts "- Port: 3000"
  puts "- Environment: #{Rails.env}"
  puts ""
  puts "🎯 Ready to start server!"
  
rescue => e
  puts "❌ Error loading Rails application:"
  puts "   #{e.message}"
  puts ""
  puts "💡 To fix this, you need to:"
  puts "   1. Install Bundler: gem install bundler"
  puts "   2. Install dependencies: bundle install"
  puts "   3. Set up database: rails db:create"
  puts "   4. Run migrations: rails db:migrate"
  puts "   5. Start server: rails server"
end
