#!/bin/bash
set -e

# HarnessBench Environment Setup Script
# Use this to provision your Lume image (Ubuntu 22.04 recommended)

echo "Starting environment setup..."

# 1. Base System Tools
sudo apt-get update && sudo apt-get install -y \
    curl git unzip build-essential pkg-config \
    libssl-dev libffi-dev zlib1g-dev \
    software-properties-common \
    python3-pip python3-dev \
    sudo jq

# 2. Languages: Go, Node, PHP, Ruby, .NET, Rust
echo "Installing languages..."

# Install Go
if ! command -v go &> /dev/null; then
    curl -L https://go.dev/dl/go1.21.6.linux-amd64.tar.gz | sudo tar -C /usr/local -xz
    echo 'export PATH=$PATH:/usr/local/go/bin' >> ~/.bashrc
fi

# Install Node.js
if ! command -v node &> /dev/null; then
    curl -fsSL https://deb.nodesource.com/setup_20.x | sudo bash -
    sudo apt-get install -y nodejs
    sudo npm install -g npm@latest pnpm
fi

# Install PHP 8.2
sudo add-apt-repository -y ppa:ondrej/php
sudo apt-get update
sudo apt-get install -y php8.2 php8.2-cli php8.2-xml php8.2-curl php8.2-mbstring php8.2-mysql
if ! command -v composer &> /dev/null; then
    curl -sS https://getcomposer.org/installer | php
    sudo mv composer.phar /usr/local/bin/composer
fi

# Install Ruby
sudo apt-get install -y ruby-full

# Install .NET 8 SDK
if ! command -v dotnet &> /dev/null; then
    curl -sSL https://dot.net/v1/dotnet-install.sh | bash /dev/stdin --channel 8.0 --install-dir /usr/share/dotnet
    echo 'export PATH=$PATH:/usr/share/dotnet' >> ~/.bashrc
fi

# Install Rust
if ! command -v cargo &> /dev/null; then
    curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y
fi

# 3. Android CLI Tools
echo "Installing Android tools..."
sudo apt-get install -y openjdk-17-jdk
sudo mkdir -p /opt/android-sdk/cmdline-tools
curl -o cmdline-tools.zip https://dl.google.com/android/repository/commandlinetools-linux-11076708_latest.zip
sudo unzip cmdline-tools.zip -d /opt/android-sdk/cmdline-tools
sudo mv /opt/android-sdk/cmdline-tools/cmdline-tools /opt/android-sdk/cmdline-tools/latest
rm cmdline-tools.zip

# 4. Specialized Build Tools: Bazel, Ninja, CMake
echo "Installing build tools..."
sudo apt-get install -y cmake ninja-build
if ! command -v bazel &> /dev/null; then
    curl -LO https://github.com/bazelbuild/bazel/releases/download/6.4.0/bazel-6.4.0-installer-linux-x86_64.sh
    chmod +x bazel-6.4.0-installer-linux-x86_64.sh
    sudo ./bazel-6.4.0-installer-linux-x86_64.sh
    rm bazel-6.4.0-installer-linux-x86_64.sh
fi

# 5. GitHub CLI
if ! command -v gh &> /dev/null; then
    curl -fsSL https://cli.github.com/packages/githubcli-archive-keyring.gpg | sudo dd of=/usr/share/keyrings/githubcli-archive-keyring.gpg
    sudo chmod go+r /usr/share/keyrings/githubcli-archive-keyring.gpg
    echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main" | sudo tee /etc/apt/sources.list.d/github-cli.list > /dev/null
    sudo apt update
    sudo apt install gh -y
fi

echo "Environment setup complete! Please restart your shell or source your .bashrc."
