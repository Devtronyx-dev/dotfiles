#!/bin/bash

# Dotfiles Backup Script
# Author: Rian Ribeiro
# Description: Backs up current configurations to dotfiles repo

set -e

DOTFILES_DIR="$HOME/dotfiles"

# Colors
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

echo -e "${GREEN}================================${NC}"
echo -e "${GREEN}  Backing up configurations...${NC}"
echo -e "${GREEN}================================${NC}"
echo ""

# Bash
echo -e "${YELLOW}[1/5] Backing up Bash...${NC}"
cp ~/.bashrc "$DOTFILES_DIR/bash/bashrc"

# Git
echo -e "${YELLOW}[2/5] Backing up Git...${NC}"
cp ~/.gitconfig "$DOTFILES_DIR/git/gitconfig"
cp ~/.gitignore_global "$DOTFILES_DIR/git/gitignore_global"

# SSH
echo -e "${YELLOW}[3/5] Backing up SSH...${NC}"
cp ~/.ssh/config "$DOTFILES_DIR/ssh/config"

# Starship
echo -e "${YELLOW}[4/5] Backing up Starship...${NC}"
cp ~/.config/starship.toml "$DOTFILES_DIR/starship/starship.toml"

# VS Code
echo -e "${YELLOW}[5/5] Backing up VS Code...${NC}"
cp ~/.config/Code/User/settings.json "$DOTFILES_DIR/vscode/settings.json"
cp ~/.config/Code/User/keybindings.json "$DOTFILES_DIR/vscode/keybindings.json"
cp -r ~/.config/Code/User/snippets "$DOTFILES_DIR/vscode/"

# List VS Code extensions
echo -e "${YELLOW}Updating VS Code extensions list...${NC}"
code --list-extensions > "$DOTFILES_DIR/vscode/extensions.txt"

echo -e "\n${GREEN}Backup complete! ✅${NC}"
echo ""
echo -e "${YELLOW}Don't forget to:${NC}"
echo "1. cd ~/dotfiles"
echo "2. git add ."
echo "3. git commit -m 'Update configurations'"
echo "4. git push"
echo ""
