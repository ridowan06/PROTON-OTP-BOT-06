# SMS Monitor Bot

A Node.js bot that monitors SMS messages and sends them to Telegram with OTP extraction and country detection. **Ready for Render deployment!**

## 🚀 Quick Deploy to Render

[![Deploy to Render](https://render.com/images/deploy-to-render-button.svg)](https://render.com/deploy)

### One-Click Deployment:
1. Click the "Deploy to Render" button above
2. Connect your GitHub repository
3. Set environment variables (see below)
4. Deploy!

## Features

- 🔍 **SMS Monitoring**: Automatically monitors SMS panel for new messages
- 📱 **Telegram Integration**: Sends formatted messages to Telegram channel
- 🌍 **Country Detection**: Maps phone numbers to countries with flag emojis
- 🔑 **OTP Extraction**: Automatically extracts OTP codes from messages
- 💾 **Database Storage**: Stores messages in Supabase with duplicate prevention
- ⚡ **Fast Processing**: Optimized for quick response and minimal delays
- 🔄 **Auto Cleanup**: Automatically deletes old records after 24 hours
- 🛡️ **Keep-alive**: Automatic restart if bot goes to sleep
- 🚀 **Render Ready**: Optimized for Render deployment

## Message Format

```
🚀⚡ OTP Received ✨🔥

⏰ Time: 2025-08-07 02:20:01
☎ Number: 244910026193
🌍 Country: Angola 🇦🇴
⚙ Service: FACEBOOK
🔑 OTP Code: `86906`
> 📱 Message: # 86906 is your Facebook code H29QFsn4Sr...

⚙ —⟩⟩ 𝙋𝙤𝙬𝙚𝙧𝙚𝙙 𝘽𝙮 ⚡ 𝘿𝙚𝙫 ⚡🌏
```

## Environment Variables

### Required for Render Deployment:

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

## Local Development

1. **Install dependencies**:
   ```bash
   npm install
   ```

2. **Run the bot directly**:
   ```bash
   npm run bot
   ```

3. **Run with server (for monitoring)**:
   ```bash
   npm start
   ```

4. **Development mode**:
   ```bash
   npm run dev
   ```

## Deployment to Render

### Method 1: Using render.yaml (Recommended)

1. **Push your code to GitHub**
2. **Connect your repository to Render**
3. **Render will automatically detect the `render.yaml` file**
4. **Set your environment variables in Render dashboard**

### Method 2: Manual Setup

1. **Create a new Web Service in Render**
2. **Connect your GitHub repository**
3. **Configure the service**:
   - **Build Command**: `npm install`
   - **Start Command**: `npm start`
   - **Environment**: `Node`
   - **Plan**: `Starter` (or higher for better performance)

4. **Add Environment Variables** in Render dashboard

## Monitoring Endpoints

Once deployed, your bot will be available at:
- **Health Check**: `https://your-app.onrender.com/`
- **Bot Status**: `https://your-app.onrender.com/status`
- **Keep-alive**: `https://your-app.onrender.com/keepalive`

## Keep-alive Feature

The keep-alive endpoint automatically:
- ✅ Checks if bot is running
- 🔄 Restarts bot if sleeping
- 📊 Reports bot health status

**Recommended**: Set up UptimeRobot to ping the keep-alive URL every 5 minutes:
```
https://your-app-name.onrender.com/keepalive
```

## Performance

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

## Troubleshooting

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

## Success Indicators

Your deployment is successful when you see:
- ✅ "Server started on port 3000"
- ✅ "Bot Active - Monitoring SMS Messages"
- ✅ "Startup notification sent to admin"
- ✅ Health check returns 200 OK

## License

ISC 