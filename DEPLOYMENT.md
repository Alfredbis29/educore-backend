# Deployment Guide for Educore Backend

## 🚀 Render Deployment

### Prerequisites
- GitHub repository with the code
- Render account (free tier available)

### Step 1: Configure Render Service

1. **Go to Render Dashboard**
   - Visit [render.com](https://render.com)
   - Sign in with your GitHub account

2. **Create New Web Service**
   - Click "New +" → "Web Service"
   - Connect your GitHub repository: `Alfredbis29/educore-backend`
   - Choose branch: `main`

3. **Configure Build Settings**
   ```
   Build Command: gem install bundler && bundle install && bundle exec rails db:create && bundle exec rails db:migrate && bundle exec rails db:seed
   Start Command: bundle exec rails server -p $PORT
   ```

4. **Environment Variables**
   ```
   RAILS_ENV=production
   JWT_SECRET=your-secret-key-here
   DATABASE_URL=postgresql://username:password@host:port/database
   ```

### Step 2: Database Setup

1. **Create PostgreSQL Database**
   - In Render Dashboard, go to "New +" → "PostgreSQL"
   - Name: `educore-db`
   - Plan: Free
   - Copy the connection string

2. **Update Environment Variables**
   - Add `DATABASE_URL` with the PostgreSQL connection string
   - Add `JWT_SECRET` with a secure random string

### Step 3: Deploy

1. **Manual Deploy**
   - Click "Manual Deploy" in Render dashboard
   - Wait for build to complete

2. **Automatic Deploy**
   - Push changes to GitHub
   - Render will automatically redeploy

## 🔧 Alternative Deployment Options

### Heroku
```bash
# Install Heroku CLI
# Create Heroku app
heroku create educore-backend

# Add PostgreSQL
heroku addons:create heroku-postgresql:hobby-dev

# Set environment variables
heroku config:set RAILS_ENV=production
heroku config:set JWT_SECRET=your-secret-key

# Deploy
git push heroku main
```

### Railway
```bash
# Install Railway CLI
npm install -g @railway/cli

# Login and deploy
railway login
railway init
railway up
```

### DigitalOcean App Platform
1. Connect GitHub repository
2. Select Ruby/Rails
3. Configure environment variables
4. Deploy

## 🐛 Troubleshooting

### Common Issues

1. **Build Fails - "go build" error**
   - Solution: Ensure you're using Ruby/Rails, not Go
   - Check render.yaml configuration

2. **Database Connection Error**
   - Solution: Verify DATABASE_URL is set correctly
   - Check PostgreSQL service is running

3. **JWT Secret Error**
   - Solution: Set JWT_SECRET environment variable
   - Generate a secure random string

4. **Port Binding Error**
   - Solution: Use `$PORT` environment variable
   - Rails server should bind to `0.0.0.0:$PORT`

### Environment Variables Checklist
- [ ] `RAILS_ENV=production`
- [ ] `DATABASE_URL=postgresql://...`
- [ ] `JWT_SECRET=secure-random-string`
- [ ] `SECRET_KEY_BASE=rails-secret-key`

## 📋 Post-Deployment

1. **Test API Endpoints**
   - Visit your deployed URL
   - Test all API endpoints
   - Verify database connectivity

2. **Monitor Logs**
   - Check Render logs for errors
   - Monitor database connections
   - Verify JWT authentication

3. **Set Up Monitoring**
   - Configure uptime monitoring
   - Set up error tracking
   - Monitor performance metrics

## 🔒 Security Considerations

1. **Environment Variables**
   - Never commit secrets to Git
   - Use Render's environment variable system
   - Rotate JWT secrets regularly

2. **Database Security**
   - Use strong passwords
   - Enable SSL connections
   - Regular backups

3. **API Security**
   - Implement rate limiting
   - Use HTTPS only
   - Validate all inputs

## 📊 Performance Optimization

1. **Database**
   - Add database indexes
   - Optimize queries
   - Use connection pooling

2. **Caching**
   - Implement Redis caching
   - Use CDN for static assets
   - Cache API responses

3. **Monitoring**
   - Set up application monitoring
   - Track response times
   - Monitor error rates
