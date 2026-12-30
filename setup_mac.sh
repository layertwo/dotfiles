#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"

# """ setup homebrew """
# clt must be finished before brew can install anything
if ! xcode-select -p &>/dev/null; then
    echo "Installing Xcode Command Line Tools..."
    xcode-select --install
    echo "Re-run this script once the installer finishes."
    exit 1
fi

# install homebrew
if command -v brew &>/dev/null; then
    echo "Homebrew already installed, skipping installation..."
else
    echo "Installing Homebrew..."
    sh -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi

brew doctor || true

# install packages from homebrew
brew install awscli cloc curl docker docker-compose fluxcd/tap/flux gh git go grep htop \
            inetutils iproute2mac jq kubectl-cnpg kubernetes-cli md5sha1sum neovim nmap openssh \
            openssl@3 opencode podman python3 rsync screen sops step tmux uv visidata watch \
            wget xz zsh zsh-autosuggestions zstd

# install packages from homebrew cask
brew install --cask discord waterfox ghostty keepassxc keepingyouawake opencode-desktop podman-desktop \
            proton-drive protonvpn signal obsidian the-unarchiver visual-studio-code \
            vlc wireshark-app wireshark-chmodbpf --force

# cleanup
brew cleanup

# """ docker -> podman """
# needs sudo once; symlinks /var/run/docker.sock to podman's API socket
if [ ! -e /var/run/docker.sock ]; then
    echo "Run once so the docker CLI talks to podman: sudo podman-mac-helper install"
fi

# """ setup zsh """
# install oh-my-zsh
if [ -d "$HOME/.oh-my-zsh" ]; then
    echo "oh-my-zsh already installed, skipping..."
else
    echo "Installing oh-my-zsh..."
    sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
fi

# """ link dotfiles """
for f in .zshrc .gitconfig .vimrc; do
    if [ -e "$HOME/$f" ] && [ "$(readlink "$HOME/$f")" != "$PWD/$f" ]; then
        echo "Backing up ~/$f to ~/$f.backup"
        mv "$HOME/$f" "$HOME/$f.backup"
    fi
    ln -sf "$PWD/$f" "$HOME/$f"
    echo "Linked ~/$f"
done

# """ setup neovim """
./setup_nvim.sh
