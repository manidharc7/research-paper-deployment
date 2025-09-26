#!/bin/bash

# EC2 Setup Script for Research Paper Management System
# This script sets up an Ubuntu EC2 instance for deployment

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Function to print colored output
print_status() {
    echo -e "${GREEN}[INFO]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

print_status "Setting up EC2 instance for Research Paper Management System..."

# Update system
print_status "Updating system packages..."
sudo apt update && sudo apt upgrade -y

# Install Docker
print_status "Installing Docker..."
sudo apt install -y apt-transport-https ca-certificates curl software-properties-common
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /usr/share/keyrings/docker-archive-keyring.gpg
echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/docker-archive-keyring.gpg] https://download.docker.com/linux/ubuntu $(lsb_release -cs) stable" | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null
sudo apt update
sudo apt install -y docker-ce docker-ce-cli containerd.io
sudo usermod -aG docker ubuntu

# Install Docker Compose
print_status "Installing Docker Compose..."
sudo curl -L "https://github.com/docker/compose/releases/latest/download/docker-compose-$(uname -s)-$(uname -m)" -o /usr/local/bin/docker-compose
sudo chmod +x /usr/local/bin/docker-compose

# Install Git
print_status "Installing Git..."
sudo apt install -y git

# Install AWS CLI
print_status "Installing AWS CLI..."
curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip"
sudo apt install -y unzip
unzip awscliv2.zip
sudo ./aws/install

# Install Java 17 (for backend)
print_status "Installing Java 17..."
sudo apt install -y openjdk-17-jdk

# Install Maven
print_status "Installing Maven..."
sudo apt install -y maven

# Install Node.js 18
print_status "Installing Node.js 18..."
curl -fsSL https://deb.nodesource.com/setup_18.x | sudo -E bash -
sudo apt install -y nodejs

# Install additional tools
print_status "Installing additional tools..."
sudo apt install -y htop curl wget unzip

# Clean up
print_status "Cleaning up..."
rm -rf awscliv2.zip aws/

# Verify installations
print_status "Verifying installations..."
docker --version
docker-compose --version
git --version
aws --version
java --version
mvn --version
node --version
npm --version

print_status "EC2 setup completed successfully! 🎉"
print_warning "Please logout and login again to apply docker group changes"
print_status "You can now clone your repositories and deploy the application"
