#!/usr/bin/env bash
# Installs Homebrew on macOS or Linux.
# Usage: ./scripts/install-homebrew.sh

set -euo pipefail

if command -v brew >/dev/null 2>&1; then
  echo "Homebrew already installed: $(brew --version | head -n1)"
  exit 0
fi

if [[ "${EUID:-$(id -u)}" -eq 0 ]]; then
  echo "Error: do not run this script as root. Run as a regular user; the installer will sudo when it needs to." >&2
  exit 1
fi

NONINTERACTIVE=1 /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

case "$(uname -s)" in
  Linux)  BREW_PREFIX="/home/linuxbrew/.linuxbrew" ;;
  Darwin) BREW_PREFIX="$([[ "$(uname -m)" == "arm64" ]] && echo /opt/homebrew || echo /usr/local)" ;;
  *)      BREW_PREFIX="" ;;
esac

if [[ -n "$BREW_PREFIX" && -x "$BREW_PREFIX/bin/brew" ]]; then
  echo
  echo "Homebrew installed. To use it in this shell:"
  echo "  eval \"\$($BREW_PREFIX/bin/brew shellenv)\""
fi
