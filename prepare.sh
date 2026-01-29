#!/bin/bash

# Prepare script for Start9 build verification
# This script sets up the build environment on a Debian system

set -e

echo "Installing dependencies for moltbot-startos build..."

# Update package list
sudo apt-get update

# Install required packages
sudo apt-get install -y \
    build-essential \
    curl \
    git \
    yq

# Install Docker if not present
if ! command -v docker &> /dev/null; then
    echo "Installing Docker..."
    curl -fsSL https://get.docker.com | bash
    sudo usermod -aG docker "$USER"
fi

# Install Docker Buildx
docker buildx install 2>/dev/null || true
docker buildx create --use 2>/dev/null || true

# Install Rust and Cargo (for start-sdk)
if ! command -v cargo &> /dev/null; then
    echo "Installing Rust..."
    curl https://sh.rustup.rs -sSf | sh -s -- -y
    source "$HOME/.cargo/env"
fi

# Install Start SDK
if ! command -v start-sdk &> /dev/null; then
    echo "Installing Start SDK..."
    git clone https://github.com/Start9Labs/start-os.git /tmp/start-os
    cd /tmp/start-os
    git submodule update --init --recursive
    make sdk
    cd -
fi

# Install Deno
if ! command -v deno &> /dev/null; then
    echo "Installing Deno..."
    curl -fsSL https://deno.land/x/install/install.sh | sh
fi

echo "Build environment ready!"
echo "Run 'make' to build the package."
