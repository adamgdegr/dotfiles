#!/bin/bash
set -euo pipefail

if [[ "$(uname -s)" != Darwin ]]; then
    printf '%s\n' 'This bootstrap is for macOS.' >&2
    exit 1
fi

if ! command -v brew >/dev/null && [[ ! -x /opt/homebrew/bin/brew && ! -x /usr/local/bin/brew ]]; then
    installer=$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)
    /bin/bash -c "$installer"
fi

if ! command -v brew >/dev/null; then
    if [[ -x /opt/homebrew/bin/brew ]]; then
        export PATH="/opt/homebrew/bin:$PATH"
    else
        export PATH="/usr/local/bin:$PATH"
    fi
fi

if ! brew list --formula gh >/dev/null 2>&1; then
    brew install --formula gh
fi

casks=(
    1password
    antigravity
    chatgpt
    obsidian
    raycast
    rex-app
    tailscale-app
    vorssaint
    zed
    setapp
)

for cask in "${casks[@]}"; do
    if ! brew list --cask "$cask" >/dev/null 2>&1; then
        brew install --cask "$cask"
    fi
done

printf '%s\n' 'Homebrew, GitHub CLI, and all requested casks are installed.'
