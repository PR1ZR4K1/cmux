#!/usr/bin/env bash
# Builds and launches this fork as an isolated tagged Debug app.
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"
TAG="${1:-${USER:-cmux-user}}"
TAG="$(printf '%s' "$TAG" | tr '[:upper:]' '[:lower:]' | tr -cd 'a-z0-9-')"

if [[ -z "$TAG" ]]; then
  echo "Error: supply a tag containing letters, numbers, or hyphens."
  exit 1
fi

cd "$PROJECT_DIR"

if ! xcode-select -p >/dev/null 2>&1; then
  echo "Error: Xcode command-line tools are unavailable. Install Xcode, open it once, then run:"
  echo "  xcode-select --install"
  exit 1
fi

if ! command -v zig >/dev/null 2>&1; then
  echo "Error: Zig is required. Install it with:"
  echo "  brew install zig"
  exit 1
fi

if ! command -v rustup >/dev/null 2>&1 && [[ ! -x /opt/homebrew/opt/rustup/bin/rustup ]]; then
  echo "Error: rustup is required for the Diff Sidecar. Install it with:"
  echo "  brew install rustup"
  exit 1
fi

# Keep Zig's large Ghostty dependency cache out of the checkout. Reusing it
# avoids repeat downloads and is resilient to interrupted libpng fetches.
export ZIG_GLOBAL_CACHE_DIR="${ZIG_GLOBAL_CACHE_DIR:-/tmp/cmux-zig-global-${TAG}}"
export ZIG_LOCAL_CACHE_DIR="${ZIG_LOCAL_CACHE_DIR:-/tmp/cmux-zig-local-${TAG}}"

echo "==> Setting up submodules and build dependencies..."
./scripts/setup.sh

echo "==> Building and launching tagged app: cmux DEV ${TAG}"
./scripts/reload.sh --tag "$TAG" --launch
