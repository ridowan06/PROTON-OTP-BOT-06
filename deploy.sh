#!/bin/bash

# SMS Monitor Bot - Render Deployment Script

echo "🚀 Starting SMS Monitor Bot deployment..."

# Check if we're on Render
if [ "$RENDER" = "true" ]; then
    echo "✅ Running on Render environment"
    
    # Set environment variables for Render
    export NODE_ENV=production
    export PUPPETEER_SKIP_CHROMIUM_DOWNLOAD=true
    export PUPPETEER_EXECUTABLE_PATH=/usr/bin/google-chrome-stable
    
    echo "🔧 Environment configured for Render"
else
    echo "⚠️ Not running on Render - using local environment"
fi

# Install dependencies
echo "📦 Installing dependencies..."
npm install

# Check if Chrome is available
if command -v google-chrome-stable &> /dev/null; then
    echo "✅ Chrome is available at: $(which google-chrome-stable)"
else
    echo "⚠️ Chrome not found - will use bundled Chromium"
fi

# Start the application
echo "🚀 Starting SMS Monitor Bot..."
npm start
