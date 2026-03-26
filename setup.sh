#!/bin/bash
# Neovim IDE Setup Script for Ubuntu (Experienced Admin Edition)

echo "Installing System Dependencies..."
sudo apt update
sudo apt install -y ripgrep fd-find fzf cmake unzip python3-pip libfuse2t64 curl git

echo "Installing Neovim v0.10.4..."
sudo curl -L https://github.com/neovim/neovim/releases/download/v0.10.4/nvim-linux-x86_64.appimage -o /usr/local/bin/nvim
sudo chmod +x /usr/local/bin/nvim

echo "Setting up configuration directory..."
mkdir -p ~/.config/nvim
cp init.lua ~/.config/nvim/init.lua

echo "IDE Setup Complete!"
echo "Run 'nvim' to start the automatic plugin synchronization."
