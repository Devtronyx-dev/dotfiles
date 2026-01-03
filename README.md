# Dotfiles

My personal development environment configurations for Fedora Linux.

## Overview

This repository contains configuration files (dotfiles) for:

- **Bash** - Shell configuration with modern CLI tools
- **Git** - Version control settings and aliases
- **VS Code** - Editor settings, keybindings, and snippets
- **Starship** - Modern shell prompt (Tokyo Night theme)
- **SSH** - SSH client configuration

## Features

### Bash
- Modern CLI tools configured (bat, fd, rg, fzf, eza, zoxide)
- SSH agent auto-start
- Custom aliases for productivity
- NVM integration for Node.js

### Git
- User information configured
- Smart aliases (st, co, br, ci, etc.)
- Pull with rebase by default
- Auto-fetch and auto-stash
- VS Code as default editor and diff tool

### VS Code
- Optimized editor settings
- Custom keybindings
- JavaScript/TypeScript and Python snippets
- Material Icon Theme configured
- Format on save enabled
- Essential extensions list

### Starship
- Tokyo Night color scheme
- Git status integration
- Language version indicators (Node, Python, Rust, Go, etc.)
- Docker context display
- Custom prompt symbols

### SSH
- GitHub configuration
- Connection keep-alive
- Auto-add keys to agent

## Installation

### Quick Install (New System)

```bash
# Clone the repository
git clone https://github.com/YOUR_USERNAME/dotfiles.git ~/dotfiles

# Run installation script
cd ~/dotfiles
./install.sh
```

The installation script will:
- Backup existing configurations to `~/dotfiles_backup_TIMESTAMP`
- Create symlinks to dotfiles
- Set proper permissions

### Manual Installation

```bash
# Bash
ln -sf ~/dotfiles/bash/bashrc ~/.bashrc

# Git
ln -sf ~/dotfiles/git/gitconfig ~/.gitconfig
ln -sf ~/dotfiles/git/gitignore_global ~/.gitignore_global

# SSH
mkdir -p ~/.ssh
ln -sf ~/dotfiles/ssh/config ~/.ssh/config
chmod 600 ~/.ssh/config

# Starship
mkdir -p ~/.config
ln -sf ~/dotfiles/starship/starship.toml ~/.config/starship.toml

# VS Code
mkdir -p ~/.config/Code/User
ln -sf ~/dotfiles/vscode/settings.json ~/.config/Code/User/settings.json
ln -sf ~/dotfiles/vscode/keybindings.json ~/.config/Code/User/keybindings.json
cp -r ~/dotfiles/vscode/snippets ~/.config/Code/User/
```

## Post-Installation

### 1. Install Dependencies

```bash
# Fedora
sudo dnf install git neovim fzf bat fd-find ripgrep starship eza zoxide

# Rust/Cargo (if not installed)
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh

# Install eza and zoxide via cargo
cargo install eza zoxide
```

### 2. Install VS Code Extensions

```bash
# Install essential extensions
while read extension; do
    code --install-extension $extension
done < ~/dotfiles/vscode/extensions.txt

# Or see the full list
cat ~/dotfiles/vscode/extensions-recommended.md
```

### 3. Install Fonts

```bash
# JetBrains Mono (recommended)
sudo dnf install jetbrains-mono-fonts

# Or manually to ~/.local/share/fonts/
```

### 4. Setup SSH Keys

```bash
# Generate new SSH key for GitHub
ssh-keygen -t ed25519 -C "your_email@example.com"

# Add to ssh-agent
eval "$(ssh-agent -s)"
ssh-add ~/.ssh/id_ed25519

# Copy public key and add to GitHub
cat ~/.ssh/id_ed25519.pub
```

### 5. Reload Configurations

```bash
# Reload bash
source ~/.bashrc

# Restart VS Code
# Ctrl + Shift + P → "Reload Window"
```

## Backup Current Configurations

To backup your current configurations to this repository:

```bash
cd ~/dotfiles
./backup.sh
```

This will copy all current configurations to the dotfiles directory. Don't forget to commit and push:

```bash
git add .
git commit -m "Update configurations"
git push
```

## Structure

```
dotfiles/
├── bash/
│   └── bashrc              # Bash configuration
├── git/
│   ├── gitconfig           # Git global config
│   └── gitignore_global    # Global gitignore
├── ssh/
│   └── config              # SSH client config
├── starship/
│   └── starship.toml       # Starship prompt config
├── vscode/
│   ├── settings.json       # VS Code settings
│   ├── keybindings.json    # Custom keybindings
│   ├── snippets/           # Code snippets
│   ├── extensions.txt      # Installed extensions
│   └── extensions-recommended.md  # Extensions guide
├── install.sh              # Installation script
├── backup.sh               # Backup script
└── README.md               # This file
```

## Customization

Feel free to modify any configuration file to suit your needs:

1. Edit the files in `~/dotfiles/`
2. Run `./backup.sh` to sync changes
3. Commit and push to keep your repo updated

## Tools & Technologies

- **Shell:** Bash with modern alternatives
- **Editor:** VS Code, Neovim
- **Terminal:** GNOME Terminal / Ptyxis
- **Version Control:** Git with GitHub
- **Package Manager:** DNF (Fedora), Cargo (Rust)
- **Node Version Manager:** NVM
- **Prompt:** Starship

## Credits

- Inspired by the dotfiles community
- Starship preset: Tokyo Night
- VS Code configuration based on best practices

## License

MIT License - Feel free to use and modify as you wish!

---

**Author:** Rian Ribeiro
**Email:** devtronyx@gmail.com
**Last Updated:** January 2026
