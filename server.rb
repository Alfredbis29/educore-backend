#!/usr/bin/env ruby

require 'rails'
require './config/application'

# Start the Rails application
Rails.application.initialize!

# Start the server
puts "Starting Rails server on http://localhost:3000"
puts "Press Ctrl+C to stop the server"

# Use the system's Rack server
require 'rack'
require 'rack/server'

Rack::Server.start(
  app: Rails.application,
  Port: 3000,
  Host: '0.0.0.0'
)
