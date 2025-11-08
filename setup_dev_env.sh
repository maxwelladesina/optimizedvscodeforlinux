#!/bin/bash
# Crostini / Linux Dev Environment Setup Script
# Node 22, npm, Electron, VS Code, and CPU-optimized settings

set -e

echo "=============================="
echo "Starting Dev Environment Setup"
echo "=============================="

# 1️⃣ Update packages
echo "Updating packages..."
sudo apt update && sudo apt upgrade -y

# 2️⃣ Install essential build tools
echo "Installing build tools..."
sudo apt install -y build-essential curl git

# 3️⃣ Install Node.js 22 + npm
echo "Installing Node.js 22 + npm..."
curl -fsSL https://deb.nodesource.com/setup_22.x | sudo -E bash -
sudo apt install -y nodejs

# 4️⃣ Confirm Node + npm
echo "Node and npm versions:"
node -v
npm -v

# 5️⃣ Install Electron globally
echo "Installing Electron globally..."
npm install -g electron

# 6️⃣ Install VS Code (official Microsoft build)
echo "Installing VS Code..."
sudo apt install -y wget gpg
wget -qO- https://packages.microsoft.com/keys/microsoft.asc | gpg --dearmor | sudo tee /usr/share/keyrings/packages.microsoft.gpg > /dev/null
echo "deb [arch=amd64 signed-by=/usr/share/keyrings/packages.microsoft.gpg] https://packages.microsoft.com/repos/code stable main" | sudo tee /etc/apt/sources.list.d/vscode.list
sudo apt update
sudo apt install -y code

# 7️⃣ Install mesa-utils (to check GPU / CPU rendering)
echo "Installing mesa-utils..."
sudo apt install -y mesa-utils

# 8️⃣ Verify rendering
echo "Checking OpenGL renderer..."
glxinfo | grep "OpenGL renderer" || echo "glxinfo not working or no OpenGL info"

# 9️⃣ Optional: VS Code flags for smoother CPU rendering
echo "Setting VS Code to disable GPU by default for smoother performance..."
echo 'alias code="code --disable-gpu"' >> ~/.bashrc
source ~/.bashrc

echo "=============================="
echo "Dev Environment Setup Complete!"
echo "Node + npm + Electron + VS Code installed."
echo "Use 'code .' to open VS Code safely."
echo "=============================="
