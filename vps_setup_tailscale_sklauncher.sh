#!/bin/bash

# VPS Setup Script for Tailscale + SKLauncher
# Tested on Ubuntu 22.04+

# Update and upgrade the system
echo "Updating system..."
sudo apt update && sudo apt upgrade -y

# Install required packages
echo "Installing dependencies..."
sudo apt install -y wget curl zip unzip openjdk-17-jre openjdk-17-jdk software-properties-common

# Install Tailscale
echo "Installing Tailscale..."
curl -fsSL https://tailscale.com/install.sh | sh

# Start and authenticate Tailscale
echo "Starting Tailscale. Authenticate via the link provided:"
sudo tailscale up

# Download SKLauncher
SKLAUNCHER_PATH="/opt/SKlauncher.jar"
if [ ! -f "$SKLAUNCHER_PATH" ]; then
    echo "Downloading SKLauncher..."
    wget https://skmedix.pl/downloads/SKlauncher.jar -O "$SKLAUNCHER_PATH"
else
    echo "SKLauncher already downloaded at $SKLAUNCHER_PATH"
fi

# Create SKLauncher startup script
echo "Creating SKLauncher shortcut..."
echo -e '#!/bin/bash\njava -jar /opt/SKlauncher.jar' | sudo tee /usr/local/bin/sklauncher > /dev/null
sudo chmod +x /usr/local/bin/sklauncher

# Install lightweight desktop environment (optional)
echo "Installing lightweight desktop environment (optional)..."
echo "You can skip this step if you will be running SKLauncher via console."
read -p "Do you want to install XFCE4 and VNC for desktop GUI? (y/n): " install_gui
if [[ "$install_gui" == "y" ]]; then
    sudo apt install -y xfce4 xfce4-goodies tightvncserver
    echo "XFCE and VNC installed. Use 'tightvncserver' to start a VNC session."
fi

# Final instructions
echo "--------------------------------------------------"
echo "VPS setup complete!"
echo "Run SKLauncher with the command: sklauncher"
echo "To configure Tailscale or connect nodes, use: sudo tailscale"
echo "--------------------------------------------------"