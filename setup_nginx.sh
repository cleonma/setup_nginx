#!/bin/bash

# setup_nginx.sh
# A simple automation script to install and start NGINX

# Exit immediately if a command exits with a non-zero status
set -e

echo "=============================="
echo "🚀 Starting NGINX setup..."
echo "=============================="

# Update package lists
echo "🔄 Updating package list..."
sudo apt update -y

# Install nginx if not installed
echo "📦 Installing NGINX..."
sudo apt install nginx -y

# Enable nginx to start on boot
echo "🧩 Enabling NGINX service..."
sudo systemctl enable nginx

# Start nginx
echo "▶️ Starting NGINX..."
sudo systemctl start nginx

# Test
echo "Hello from Cleon's DevOps Project!" | sudo tee /var/www/html/index.html
sudo systemctl status nginx --no-pager

echo "=============================="
echo "✅ NGINX installation complete!"
echo "=============================="
