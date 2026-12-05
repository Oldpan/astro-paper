#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="${REPO_DIR:-$HOME/astro-paper}"
WEB_DIR="${WEB_DIR:-/var/www/astro-paper}"
export NODE_OPTIONS="${NODE_OPTIONS:---max-old-space-size=2048}"

cd "$REPO_DIR"
git fetch origin
git pull --ff-only origin "$(git rev-parse --abbrev-ref HEAD)"

if command -v corepack >/dev/null 2>&1; then
  corepack enable
fi

pnpm install --frozen-lockfile
pnpm build

mkdir -p "$WEB_DIR"
if command -v rsync >/dev/null 2>&1; then
  rsync -a --delete --exclude '.git' "$REPO_DIR/dist/" "$WEB_DIR/"
else
  find "$WEB_DIR" -mindepth 1 -delete
  cp -a "$REPO_DIR/dist/." "$WEB_DIR/"
fi

echo "Deployed $(git rev-parse --short HEAD) to $WEB_DIR"
