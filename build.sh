#!/bin/bash

# Install Chrome dependencies for Puppeteer
echo "Installing Chrome dependencies..."

# Update package list
apt-get update

# Install required packages
apt-get install -y \
    wget \
    gnupg \
    curl \
    ca-certificates \
    fonts-liberation \
    libasound2 \
    libatk-bridge2.0-0 \
    libatk1.0-0 \
    libatspi2.0-0 \
    libcups2 \
    libdbus-1-3 \
    libdrm2 \
    libgtk-3-0 \
    libnspr4 \
    libnss3 \
    libxcomposite1 \
    libxdamage1 \
    libxrandr2 \
    libxss1 \
    libxtst6 \
    xdg-utils \
    libx11-xcb1 \
    libxcb-dri3-0 \
    libxkbcommon0 \
    libxrandr2 \
    libgbm1 \
    libasound2

# Download and install Google Chrome
wget -q -O - https://dl-ssl.google.com/linux/linux_signing_key.pub | apt-key add -
echo "deb [arch=amd64] http://dl.google.com/linux/chrome/deb/ stable main" > /etc/apt/sources.list.d/google.list
apt-get update
apt-get install -y google-chrome-stable

# Create symlink for compatibility
ln -sf /usr/bin/google-chrome-stable /usr/bin/chromium-browser

echo "Chrome installation completed!"

# Install Node.js dependencies
npm install

echo "Build completed successfully!" 