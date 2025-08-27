# SMS Monitor Bot - Render Deployment Guide

## 🚀 Quick Deploy to Render

### Prerequisites
- GitHub account with your SMS Monitor Bot repository
- Render account (free tier available)

### Step 1: Prepare Your Repository

1. **Push your code to GitHub**:
   ```bash
   git add .
   git commit -m "Ready for Render deployment"
   git push origin main
   ```

2. **Ensure these files are in your repository**:
   - `render.yaml` - Render configuration
   - `package.json` - Node.js dependencies
   - `server.js` - Main server file
   - `bot.js` - SMS monitoring bot
   - All other required files

### Step 2: Deploy to Render

1. **Go to [Render Dashboard](https://dashboard.render.com/)**
2. **Click "New +" → "Web Service"**
3. **Connect your GitHub repository**
4. **Configure the service**:
   - **Name**: `sms-monitor-bot`
   - **Environment**: `Node`
   - **Region**: Choose closest to you
   - **Branch**: `main`
   - **Build Command**: `npm install`
   - **Start Command**: `npm start`
   - **Plan**: `Starter` (recommended for better performance)

### Step 3: Set Environment Variables

In your Render service dashboard, go to **Environment** tab and add these variables:

#### Required Environment Variables:
```env
# SMS Panel Configuration
SMS_PANEL_LOGIN_URL=http://your-sms-panel-url/login
SMS_PANEL_DASHBOARD_URL=http://your-sms-panel-url/dashboard
SMS_PANEL_USERNAME=your_username
SMS_PANEL_PASSWORD=your_password

# Telegram Configuration
TELEGRAM_BOT_TOKEN=your_bot_token_here
TELEGRAM_CHANNEL_ID=your_channel_id_here
TELEGRAM_ADMIN_ID=your_admin_id_here
TELEGRAM_ADMIN_USERNAME=@your_admin_username

# Supabase Configuration
SUPABASE_URL=your_supabase_url_here
SUPABASE_KEY=your_supabase_key_here

# Button URLs
NUMBER_BOT_URL=https://t.me/your_number_bot
MAIN_CHANNEL_URL=https://t.me/your_main_channel
OWNER_URL=https://t.me/your_owner_username

# Server Configuration
NODE_ENV=production
PUPPETEER_EXECUTABLE_PATH=/usr/bin/google-chrome-stable
PUPPETEER_SKIP_CHROMIUM_DOWNLOAD=true
```

### Step 4: Deploy

1. **Click "Create Web Service"**
2. **Wait for deployment** (usually 2-5 minutes)
3. **Check the logs** for any errors

## 🔍 Monitoring Your Deployment

### Health Check Endpoints

Once deployed, your bot will be available at:
- **Main URL**: `https://your-app-name.onrender.com`
- **Health Check**: `https://your-app-name.onrender.com/`
- **Bot Status**: `https://your-app-name.onrender.com/status`
- **Keep-alive**: `https://your-app-name.onrender.com/keepalive`

### Keep-alive Feature

The keep-alive endpoint automatically:
- ✅ Checks if bot is running
- 🔄 Restarts bot if sleeping
- 📊 Reports bot health status

**Recommended**: Set up UptimeRobot to ping the keep-alive URL every 5 minutes:
```
https://your-app-name.onrender.com/keepalive
```

## 🛠️ Troubleshooting

### Common Issues

1. **Build Fails**:
   - Check if all dependencies are in `package.json`
   - Ensure Node.js version is >=20.0.0

2. **Bot Not Starting**:
   - Check environment variables are set correctly
   - Review logs in Render dashboard

3. **Memory Issues**:
   - Bot is configured to use max 512MB
   - Automatic garbage collection is enabled

4. **Puppeteer Issues**:
   - Chrome is pre-installed on Render
   - Bot uses system Chrome instead of bundled version

### Logs and Debugging

1. **View Logs**: Go to your Render service → Logs tab
2. **Real-time Logs**: Click "View Logs" for live monitoring
3. **Error Tracking**: Check for any error messages in logs

## 🔄 Auto-Deploy

- **Automatic**: Every push to `main` branch triggers deployment
- **Manual**: You can manually deploy from Render dashboard
- **Rollback**: Previous deployments can be restored if needed

## 📊 Performance

### Render Starter Plan Features:
- **Memory**: 512MB RAM
- **CPU**: Shared CPU
- **Storage**: 1GB disk space
- **Bandwidth**: Unlimited
- **Uptime**: 99.9% (with keep-alive)

### Optimizations:
- ✅ Memory usage optimized
- ✅ Automatic garbage collection
- ✅ Keep-alive mechanism
- ✅ Error handling and recovery
- ✅ Process monitoring

## 🎯 Success Indicators

Your deployment is successful when you see:
- ✅ "Server started on port 3000"
- ✅ "Bot Active - Monitoring SMS Messages"
- ✅ "Startup notification sent to admin"
- ✅ Health check returns 200 OK

## 🔗 Useful Links

- [Render Documentation](https://render.com/docs)
- [Node.js on Render](https://render.com/docs/deploy-node-express-app)
- [Environment Variables](https://render.com/docs/environment-variables)
- [Health Checks](https://render.com/docs/health-checks) 