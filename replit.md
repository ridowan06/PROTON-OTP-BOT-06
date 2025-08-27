# SMS Telegram Bot Monitor

## Overview

This is a Node.js application that monitors an SMS panel website and automatically forwards new SMS messages to a Telegram channel. The system uses web scraping to monitor SMS logs and provides real-time notifications through Telegram Bot API.

**Current Status**: ✅ FULLY OPERATIONAL & ACTIVELY MONITORING
- Telegram bot successfully connected (@your_bot_username)
- SMS panel login automated with automatic captcha solving
- Real-time monitoring active (checks every 30 seconds)
- Message formatting matches user specifications exactly
- **CONFIRMED WORKING**: Successfully detected and forwarded SMS messages to Telegram
- Dashboard access: UNITED SMS | SMS CDR Stats
- Captcha solver: Handles mathematical captchas automatically (e.g., "5 + 4 = 9", "8 + 3 = 11")
- Persistent dashboard monitoring: Always stays on SMSCDRStats page with automatic re-login detection
- Persistent message storage: JSON file tracks sent messages to prevent duplicates across bot restarts
- Automatic cleanup: Removes messages older than 72 hours to maintain efficiency

## User Preferences

Preferred communication style: Simple, everyday language.

## System Architecture

### Application Type
- **Backend Service**: Node.js application running as a continuous monitoring service
- **Architecture Pattern**: Event-driven monitoring with scheduled tasks
- **Runtime**: Node.js with ES6 modules

### Core Components
1. **SMS Monitor**: Web scraping service using Puppeteer
2. **Telegram Bot**: Message forwarding service using Telegram Bot API
3. **Main Application**: Orchestration and monitoring loop
4. **Configuration Management**: Environment-based configuration
5. **Utility Functions**: OTP extraction and time conversion helpers

## Key Components

### SMS Monitor (`smsMonitor.js`)
- **Purpose**: Automates login to SMS panel and scrapes latest SMS data
- **Technology**: Puppeteer (headless Chrome browser automation)
- **Features**:
  - Automated login with configurable selectors
  - Table scraping for SMS data extraction
  - Session management and error handling
  - Configurable browser settings (headless/visible mode)

### Telegram Bot (`telegramBot.js`)
- **Purpose**: Sends formatted SMS notifications to Telegram channel
- **Technology**: node-telegram-bot-api
- **Features**:
  - Bot initialization and authentication
  - Channel access verification
  - Markdown message formatting
  - Error handling and connection testing

### Main Application (`index.js`)
- **Purpose**: Orchestrates the monitoring loop and coordinates components
- **Features**:
  - Continuous monitoring loop with configurable intervals
  - Duplicate message prevention using hash comparison
  - Graceful error handling and recovery
  - Scheduled cache cleanup

### Configuration (`config.js`)
- **Purpose**: Centralized configuration management
- **Features**:
  - Environment variable support with fallbacks
  - SMS panel login configuration
  - Telegram bot settings
  - Browser and monitoring parameters

### Utilities (`utils.js`)
- **Purpose**: Helper functions for data processing
- **Features**:
  - OTP code extraction using multiple regex patterns
  - Timestamp conversion to Indian Standard Time (IST)
  - Message hashing for duplicate detection

## Data Flow

1. **Initialization Phase**:
   - Load configuration from environment variables
   - Initialize Telegram bot and verify channel access
   - Launch Puppeteer browser and login to SMS panel

2. **Monitoring Loop**:
   - Scrape latest SMS from panel table (first row)
   - Extract OTP code from message content
   - Compare with last sent message to prevent duplicates
   - Format message with timestamp, number, and extracted OTP
   - Send formatted message to Telegram channel

3. **Error Handling**:
   - Retry failed operations with configurable intervals
   - Browser session recovery on connection loss
   - Telegram API error handling

## External Dependencies

### Core Dependencies
- **puppeteer**: Web scraping and browser automation
- **node-telegram-bot-api**: Telegram Bot API integration
- **node-cron**: Task scheduling for cache cleanup

### SMS Panel Integration
- Configurable login URL and authentication
- Customizable CSS selectors for web elements
- Session management for authenticated access

### Telegram Integration
- Bot token authentication
- Channel ID for message destination
- Admin username configuration

## Deployment Strategy

### Environment Configuration
- **Production**: Headless browser mode enabled
- **Development**: Visual browser mode for debugging
- **Environment Variables**: All sensitive data externalized

### Browser Configuration
- Optimized for server environments (no-sandbox, disable-gpu)
- Memory-efficient settings for long-running processes
- User agent spoofing for stealth operation

### Monitoring & Reliability
- 30-second monitoring intervals
- 1-minute retry intervals on errors
- Automatic session recovery
- 24-hour cache cleanup schedule

### Security Considerations
- Credentials stored in environment variables
- No hardcoded sensitive information
- Browser security flags for sandboxed execution

### Scalability Notes
- Single-instance design (no horizontal scaling)
- Memory-efficient message hashing
- Configurable monitoring intervals for performance tuning
- Browser resource management for long-term stability