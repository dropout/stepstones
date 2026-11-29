#!/usr/bin/env bash
# Prepares a git worktree: copies gitignored Firebase configs from the main checkout and resolves packages.
# Usage: bash support/maintenance_scripts/setup_worktree.sh [--no-pub]
set -euo pipefail

worktree_root=$(git rev-parse --show-toplevel)
main_root=$(git worktree list --porcelain | awk '/^worktree /{print $2; exit}')

if [[ "$worktree_root" == "$main_root" ]]; then
  echo "Already in the main checkout; nothing to copy."
else
  # Signing keys (key.properties, *.jks) stay in the main checkout on purpose.
  configs=(
    apps/mobile_app/ios/config/staging/GoogleService-Info.plist
    apps/mobile_app/ios/config/prod/GoogleService-Info.plist
    apps/mobile_app/android/app/src/staging/google-services.json
    apps/mobile_app/android/app/src/prod/google-services.json
  )
  for rel in "${configs[@]}"; do
    src="$main_root/$rel"
    dst="$worktree_root/$rel"
    if [[ ! -f "$src" ]]; then
      echo "missing in main checkout: $rel"
    elif [[ -f "$dst" ]]; then
      echo "exists: $rel"
    else
      mkdir -p "$(dirname "$dst")"
      cp "$src" "$dst"
      echo "copied: $rel"
    fi
  done
fi

if [[ "${1:-}" != "--no-pub" ]]; then
  # One root resolution covers every pub workspace member.
  (cd "$worktree_root" && flutter pub get >/dev/null) && echo "pub get: ok"
fi
