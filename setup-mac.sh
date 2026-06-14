#!/bin/bash
# Stratiflux DevX Mac Setup Script

set -e

echo "Starting Stratiflux DevX Mac Setup..."

# Install Homebrew if not present
if test ! $(which brew); then
    echo "Installing homebrew..."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi

echo "Updating homebrew..."
brew update

echo "Installing essential packages..."
brew install git awscli terraform node pnpm docker

echo "Setup complete! Welcome to Stratiflux."
