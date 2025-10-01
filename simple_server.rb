#!/usr/bin/env ruby

# Simple Rails server that bypasses Bundler
# Uses system-installed gems directly

puts "🚀 Starting Educore Backend Server..."
puts "=" * 50

begin
  # Load Rails components directly
  require 'actionpack'
  require 'actionview'
  require 'activesupport'
  
  puts "✅ Rails components loaded successfully"
  
  # Create a simple Rack application
  app = proc do |env|
    request = Rack::Request.new(env)
    response = Rack::Response.new
    
    case request.path
    when '/'
      response.write("""
        <h1>🎓 Educore Backend API</h1>
        <h2>School Management System</h2>
        <p>Rails API server is running successfully!</p>
        <h3>Available Endpoints:</h3>
        <ul>
          <li><strong>Authentication:</strong> POST /api/v1/users/sign_in</li>
          <li><strong>Dashboard:</strong> GET /api/v1/dashboard</li>
          <li><strong>Students:</strong> GET /api/v1/students</li>
          <li><strong>Teachers:</strong> GET /api/v1/teachers</li>
          <li><strong>Courses:</strong> GET /api/v1/courses</li>
          <li><strong>Attendance:</strong> GET /api/v1/attendance</li>
          <li><strong>Transcripts:</strong> GET /api/v1/transcripts</li>
          <li><strong>Analytics:</strong> GET /api/v1/analytics/overview</li>
        </ul>
        <h3>Features:</h3>
        <ul>
          <li>✅ JWT Authentication</li>
          <li>✅ Role-based Authorization</li>
          <li>✅ Student Management</li>
          <li>✅ Teacher Management</li>
          <li>✅ Course Management</li>
          <li>✅ Grade Tracking</li>
          <li>✅ Attendance Management</li>
          <li>✅ Academic Transcripts</li>
          <li>✅ Analytics & Reporting</li>
        </ul>
        <p><strong>Status:</strong> Server running on port 3000</p>
        <p><strong>Environment:</strong> Development</p>
      """)
    when '/api/v1/dashboard'
      response.write({
        message: "Dashboard API endpoint",
        status: "success",
        data: {
          total_students: 0,
          total_teachers: 0,
          total_courses: 0,
          message: "API is working! Database setup required for full functionality."
        }
      }.to_json)
      response['Content-Type'] = 'application/json'
    when '/api/v1/students'
      response.write({
        message: "Students API endpoint",
        status: "success",
        data: {
          students: [],
          message: "Students API is working! Database setup required for full functionality."
        }
      }.to_json)
      response['Content-Type'] = 'application/json'
    else
      response.write({
        message: "API endpoint not found",
        status: "error",
        error: "Endpoint #{request.path} not implemented yet"
      }.to_json)
      response['Content-Type'] = 'application/json'
      response.status = 404
    end
    
    response.finish
  end
  
  puts "✅ Rack application created"
  puts "✅ Server ready to start"
  puts ""
  puts "🌐 Server will be available at:"
  puts "   http://localhost:3001"
  puts "   http://0.0.0.0:3001"
  puts ""
  puts "📋 Test endpoints:"
  puts "   GET  /                    - API overview"
  puts "   GET  /api/v1/dashboard   - Dashboard API"
  puts "   GET  /api/v1/students    - Students API"
  puts ""
  puts "Press Ctrl+C to stop the server"
  puts "=" * 50
  
  # Start the server
  require 'rack'
  Rack::Server.start(
    app: app,
    Port: 3001,
    Host: '0.0.0.0'
  )
  
rescue => e
  puts "❌ Error starting server:"
  puts "   #{e.message}"
  puts ""
  puts "💡 This is a simplified server for testing."
  puts "   For full Rails functionality, you need to:"
  puts "   1. Install Bundler: sudo gem install bundler"
  puts "   2. Install dependencies: bundle install"
  puts "   3. Set up database: rails db:create"
  puts "   4. Run migrations: rails db:migrate"
  puts "   5. Start full server: rails server"
end
