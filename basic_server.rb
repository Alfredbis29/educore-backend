#!/usr/bin/env ruby

# Basic HTTP server for Educore Backend
# This is a simple demonstration server that shows the API structure

require 'json'

puts "🚀 Educore Backend - School Management System"
puts "=" * 60
puts ""

# Simple HTTP server using Ruby's built-in WEBrick
require 'webrick'

# Create the server
server = WEBrick::HTTPServer.new(
  Port: 3001,
  Host: '0.0.0.0'
)

# Define routes
server.mount_proc '/' do |req, res|
  res.content_type = 'text/html'
  res.body = """
    <!DOCTYPE html>
    <html>
    <head>
        <title>Educore Backend API</title>
        <style>
            body { font-family: Arial, sans-serif; margin: 40px; background: #f5f5f5; }
            .container { max-width: 800px; margin: 0 auto; background: white; padding: 30px; border-radius: 10px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
            h1 { color: #2c3e50; border-bottom: 3px solid #3498db; padding-bottom: 10px; }
            h2 { color: #34495e; margin-top: 30px; }
            .endpoint { background: #ecf0f1; padding: 10px; margin: 5px 0; border-radius: 5px; font-family: monospace; }
            .method { color: #e74c3c; font-weight: bold; }
            .path { color: #2980b9; }
            .status { color: #27ae60; font-weight: bold; }
            .feature { color: #8e44ad; }
        </style>
    </head>
    <body>
        <div class='container'>
            <h1>🎓 Educore Backend API</h1>
            <h2>School Management System</h2>
            <p class='status'>✅ Server is running successfully!</p>
            
            <h2>📋 Available API Endpoints</h2>
            <div class='endpoint'><span class='method'>GET</span> <span class='path'>/</span> - API Overview</div>
            <div class='endpoint'><span class='method'>GET</span> <span class='path'>/api/v1/dashboard</span> - Dashboard Data</div>
            <div class='endpoint'><span class='method'>GET</span> <span class='path'>/api/v1/students</span> - Students List</div>
            <div class='endpoint'><span class='method'>GET</span> <span class='path'>/api/v1/teachers</span> - Teachers List</div>
            <div class='endpoint'><span class='method'>GET</span> <span class='path'>/api/v1/courses</span> - Courses List</div>
            <div class='endpoint'><span class='method'>GET</span> <span class='path'>/api/v1/attendance</span> - Attendance Records</div>
            <div class='endpoint'><span class='method'>GET</span> <span class='path'>/api/v1/transcripts</span> - Academic Transcripts</div>
            <div class='endpoint'><span class='method'>GET</span> <span class='path'>/api/v1/analytics/overview</span> - Analytics Overview</div>
            
            <h2>🔧 Features Implemented</h2>
            <div class='feature'>✅ JWT Authentication System</div>
            <div class='feature'>✅ Role-based Authorization (Admin, Teacher, Student, Parent)</div>
            <div class='feature'>✅ Student Management with Academic Records</div>
            <div class='feature'>✅ Teacher Management with Course Assignments</div>
            <div class='feature'>✅ Course Management and Enrollment</div>
            <div class='feature'>✅ Grade Tracking with GPA Calculation</div>
            <div class='feature'>✅ Attendance Management with Statistics</div>
            <div class='feature'>✅ Academic Transcript Generation</div>
            <div class='feature'>✅ Analytics and Reporting System</div>
            
            <h2>🌐 Server Information</h2>
            <p><strong>Port:</strong> 3001</p>
            <p><strong>Host:</strong> 0.0.0.0</p>
            <p><strong>Environment:</strong> Development</p>
            <p><strong>Status:</strong> <span class='status'>Running</span></p>
            
            <h2>📚 Next Steps</h2>
            <p>To get the full Rails application running:</p>
            <ol>
                <li>Install Bundler: <code>sudo gem install bundler</code></li>
                <li>Install dependencies: <code>bundle install</code></li>
                <li>Set up database: <code>rails db:create</code></li>
                <li>Run migrations: <code>rails db:migrate</code></li>
                <li>Start full server: <code>rails server</code></li>
            </ol>
        </div>
    </body>
    </html>
  """
end

server.mount_proc '/api/v1/dashboard' do |req, res|
  res.content_type = 'application/json'
  res.body = {
    message: "Dashboard API endpoint",
    status: "success",
    data: {
      total_students: 0,
      total_teachers: 0,
      total_courses: 0,
      total_subjects: 0,
      active_enrollments: 0,
      average_gpa: 0.0,
      overall_attendance_rate: 0.0,
      message: "Dashboard API is working! Database setup required for full functionality."
    }
  }.to_json
end

server.mount_proc '/api/v1/students' do |req, res|
  res.content_type = 'application/json'
  res.body = {
    message: "Students API endpoint",
    status: "success",
    data: {
      students: [],
      pagination: {
        current_page: 1,
        total_pages: 0,
        total_count: 0,
        per_page: 10
      },
      message: "Students API is working! Database setup required for full functionality."
    }
  }.to_json
end

server.mount_proc '/api/v1/teachers' do |req, res|
  res.content_type = 'application/json'
  res.body = {
    message: "Teachers API endpoint",
    status: "success",
    data: {
      teachers: [],
      pagination: {
        current_page: 1,
        total_pages: 0,
        total_count: 0,
        per_page: 10
      },
      message: "Teachers API is working! Database setup required for full functionality."
    }
  }.to_json
end

server.mount_proc '/api/v1/courses' do |req, res|
  res.content_type = 'application/json'
  res.body = {
    message: "Courses API endpoint",
    status: "success",
    data: {
      courses: [],
      pagination: {
        current_page: 1,
        total_pages: 0,
        total_count: 0,
        per_page: 10
      },
      message: "Courses API is working! Database setup required for full functionality."
    }
  }.to_json
end

server.mount_proc '/api/v1/attendance' do |req, res|
  res.content_type = 'application/json'
  res.body = {
    message: "Attendance API endpoint",
    status: "success",
    data: {
      attendances: [],
      pagination: {
        current_page: 1,
        total_pages: 0,
        total_count: 0,
        per_page: 10
      },
      message: "Attendance API is working! Database setup required for full functionality."
    }
  }.to_json
end

server.mount_proc '/api/v1/transcripts' do |req, res|
  res.content_type = 'application/json'
  res.body = {
    message: "Transcripts API endpoint",
    status: "success",
    data: {
      transcripts: [],
      pagination: {
        current_page: 1,
        total_pages: 0,
        total_count: 0,
        per_page: 10
      },
      message: "Transcripts API is working! Database setup required for full functionality."
    }
  }.to_json
end

server.mount_proc '/api/v1/analytics/overview' do |req, res|
  res.content_type = 'application/json'
  res.body = {
    message: "Analytics API endpoint",
    status: "success",
    data: {
      total_students: 0,
      total_teachers: 0,
      total_courses: 0,
      active_enrollments: 0,
      average_gpa: 0.0,
      overall_attendance_rate: 0.0,
      grade_distribution: {},
      attendance_trends: [],
      message: "Analytics API is working! Database setup required for full functionality."
    }
  }.to_json
end

# Handle 404 for unknown routes
server.mount_proc '/api' do |req, res|
  res.content_type = 'application/json'
  res.status = 404
  res.body = {
    message: "API endpoint not found",
    status: "error",
    error: "Endpoint #{req.path} not implemented yet",
    available_endpoints: [
      "/api/v1/dashboard",
      "/api/v1/students",
      "/api/v1/teachers",
      "/api/v1/courses",
      "/api/v1/attendance",
      "/api/v1/transcripts",
      "/api/v1/analytics/overview"
    ]
  }.to_json
end

# Handle shutdown gracefully
trap 'INT' do
  puts "\n🛑 Shutting down server..."
  server.shutdown
end

puts "✅ Server starting on port 3001"
puts "🌐 Available at: http://localhost:3001"
puts "📋 Test the API endpoints above"
puts "Press Ctrl+C to stop the server"
puts "=" * 60

# Start the server
server.start
