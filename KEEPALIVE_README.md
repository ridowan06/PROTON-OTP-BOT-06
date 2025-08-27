# Keep-Alive Feature Documentation

## Overview

The SMS Monitor Bot now includes a **keep-alive** feature that automatically detects if the bot is sleeping or not running properly and restarts it immediately when you visit the keep-alive URL.

## How It Works

1. **Health Check**: The keep-alive endpoint performs a comprehensive health check on the bot
2. **Automatic Restart**: If the bot is not healthy (sleeping, not logged in, or on wrong page), it automatically restarts
3. **Status Reporting**: Returns detailed status information about the bot's health

## Endpoints

### Keep-Alive Endpoint
```
GET http://localhost:3000/keepalive
```

**Response Examples:**

✅ **Bot is running normally:**
```json
{
    "status": "OK",
    "message": "Bot is running normally and healthy",
    "botRunning": true,
    "action": "none",
    "healthStatus": "running",
    "timestamp": "2025-08-07T09:47:18.332Z"
}
```

🔄 **Bot was restarted:**
```json
{
    "status": "OK",
    "message": "Bot was not healthy (not_logged_in) and has been restarted successfully",
    "botRunning": true,
    "action": "restarted",
    "previousStatus": "not_logged_in",
    "timestamp": "2025-08-07T09:47:18.332Z"
}
```

### Status Endpoint
```
GET http://localhost:3000/status
```

**Response:**
```json
{
    "status": "OK",
    "botRunning": true,
    "timestamp": "2025-08-07T09:47:25.255Z",
    "uptime": 22.2172981
}
```

## Health Check Criteria

The keep-alive feature checks the following:

1. **Bot Running**: `isRunning` flag is true
2. **Bot Logged In**: `isLoggedIn` flag is true
3. **Page Accessible**: Browser page exists and is accessible
4. **Correct Dashboard**: Bot is on the SMSCDRStats dashboard page
5. **Interactive Elements**: Show Report button is available

## Usage

### Manual Check
Simply visit the keep-alive URL in your browser:
```
http://localhost:3000/keepalive
```

### Automated Monitoring
You can set up automated monitoring by:
1. Using a service like UptimeRobot to ping the keep-alive URL every few minutes
2. Creating a cron job to curl the keep-alive endpoint
3. Using a monitoring service to check the endpoint regularly

### Example curl command:
```bash
curl http://localhost:3000/keepalive
```

## Benefits

- ✅ **Automatic Recovery**: Bot restarts automatically if it's sleeping
- ✅ **No Manual Intervention**: No need to manually restart the bot
- ✅ **Health Monitoring**: Comprehensive health checks
- ✅ **Status Reporting**: Detailed status information
- ✅ **Reliable Operation**: Ensures bot stays running 24/7

## Troubleshooting

If the keep-alive endpoint returns an error:

1. **Check if server is running**: Ensure the server is started with `node start-server.js`
2. **Check port availability**: Make sure port 3000 is not blocked
3. **Check bot logs**: Look for any error messages in the console
4. **Manual restart**: If needed, manually restart the server

## Integration

You can integrate this with:
- **UptimeRobot**: Set up monitoring for the keep-alive URL
- **Cron Jobs**: Regular health checks
- **Monitoring Services**: Professional monitoring solutions
- **Telegram Notifications**: Send alerts when bot is restarted
