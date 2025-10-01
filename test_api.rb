#!/usr/bin/env ruby

# Test script for the Educore Backend API

require 'net/http'
require 'json'

puts "🧪 Testing Educore Backend API"
puts "=" * 40

def test_endpoint(path, description)
  begin
    uri = URI("http://localhost:3001#{path}")
    response = Net::HTTP.get_response(uri)
    
    if response.code == '200'
      puts "✅ #{description}"
      puts "   Status: #{response.code}"
      puts "   Content-Type: #{response['content-type']}"
      
      # Try to parse JSON response
      begin
        data = JSON.parse(response.body)
        puts "   Message: #{data['message']}" if data['message']
        puts "   Status: #{data['status']}" if data['status']
      rescue
        puts "   Response: #{response.body[0..100]}..."
      end
    else
      puts "❌ #{description}"
      puts "   Status: #{response.code}"
      puts "   Error: #{response.body}"
    end
  rescue => e
    puts "❌ #{description}"
    puts "   Error: #{e.message}"
  end
  puts ""
end

# Test all endpoints
test_endpoint('/', 'API Overview')
test_endpoint('/api/v1/dashboard', 'Dashboard API')
test_endpoint('/api/v1/students', 'Students API')
test_endpoint('/api/v1/teachers', 'Teachers API')
test_endpoint('/api/v1/courses', 'Courses API')
test_endpoint('/api/v1/attendance', 'Attendance API')
test_endpoint('/api/v1/transcripts', 'Transcripts API')
test_endpoint('/api/v1/analytics/overview', 'Analytics API')

puts "🎉 API testing complete!"
puts "🌐 Server is running at: http://localhost:3001"
puts "📋 Open http://localhost:3001 in your browser to see the full interface"
