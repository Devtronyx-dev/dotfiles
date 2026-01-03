#!/bin/bash

# Dotfiles Installation Script
# Author: Rian Ribeiro
# Description: Installs all dotfiles configurations

set -e

DOTFILES_DIR="$HOME/dotfiles"
BACKUP_DIR="$HOME/dotfiles_backup_$(date +%Y%m%d_%H%M%S)"

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${GREEN}================================${NC}"
echo -e "${GREEN}  Dotfiles Installation Script${NC}"
echo -e "${GREEN}================================${NC}"
echo ""

# Create backup directory
echo -e "${YELLOW}Creating backup directory: $BACKUP_DIR${NC}"
mkdir -p "$BACKUP_DIR"

# Function to backup and link
backup_and_link() {
    local source=$1
    local target=$2

    # Backup existing file if it exists
    if [ -e "$target" ] || [ -L "$target" ]; then
        echo -e "${YELLOW}Backing up existing: $target${NC}"
        mv "$target" "$BACKUP_DIR/"
    fi

    # Create symlink
    echo -e "${GREEN}Linking: $source -> $target${NC}"
    ln -sf "$source" "$target"
}

# Bash
echo -e "\n${GREEN}[1/5] Installing Bash configurations...${NC}"
backup_and_link "$DOTFILES_DIR/bash/bashrc" "$HOME/.bashrc"

# Git
echo -e "\n${GREEN}[2/5] Installing Git configurations...${NC}"
backup_and_link "$DOTFILES_DIR/git/gitconfig" "$HOME/.gitconfig"
backup_and_link "$DOTFILES_DIR/git/gitignore_global" "$HOME/.gitignore_global"

# SSH
echo -e "\n${GREEN}[3/5] Installing SSH configurations...${NC}"
mkdir -p "$HOME/.ssh"
backup_and_link "$DOTFILES_DIR/ssh/config" "$HOME/.ssh/config"
chmod 600 "$HOME/.ssh/config"

# Starship
echo -e "\n${GREEN}[4/5] Installing Starship configurations...${NC}"
mkdir -p "$HOME/.config"
backup_and_link "$DOTFILES_DIR/starship/starship.toml" "$HOME/.config/starship.toml"

# VS Code
echo -e "\n${GREEN}[5/5] Installing VS Code configurations...${NC}"
mkdir -p "$HOME/.config/Code/User"
backup_and_link "$DOTFILES_DIR/vscode/settings.json" "$HOME/.config/Code/User/settings.json"
backup_and_link "$DOTFILES_DIR/vscode/keybindings.json" "$HOME/.config/Code/User/keybindings.json"

# Copy snippets (not symlink to allow customization)
if [ -d "$DOTFILES_DIR/vscode/snippets" ]; then
    echo -e "${GREEN}Copying VS Code snippets...${NC}"
    cp -r "$DOTFILES_DIR/vscode/snippets" "$HOME/.config/Code/User/"
fi

echo -e "\n${GREEN}================================${NC}"
echo -e "${GREEN}  Installation Complete! 🎉${NC}"
echo -e "${GREEN}================================${NC}"
echo ""
echo -e "${YELLOW}Backup of old configs saved to:${NC}"
echo -e "$BACKUP_DIR"
echo ""
echo -e "${YELLOW}Next steps:${NC}"
echo "1. Reload bash: source ~/.bashrc"
echo "2. Restart VS Code"
echo "3. Install VS Code extensions (see vscode/extensions-recommended.md)"
echo ""
