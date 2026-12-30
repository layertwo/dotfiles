#!/bin/bash
# setup script for neovim
set -euo pipefail
cd "$(dirname "$0")"

mkdir -p ~/.config/nvim ~/.nvim/undo

if [ -e ~/.config/nvim/init.lua ] && [ "$(readlink ~/.config/nvim/init.lua)" != "$PWD/.config/nvim/init.lua" ]; then
    echo "Backing up existing init.lua to init.lua.backup..."
    mv ~/.config/nvim/init.lua ~/.config/nvim/init.lua.backup
fi
ln -sf "$PWD/.config/nvim/init.lua" ~/.config/nvim/init.lua
echo "Linked ~/.config/nvim/init.lua"
