#!/usr/bin/env bash
# OpenClaw Tray installer wrapper.
# Keep the official OpenClaw installer as the source of truth; only change npm registry.
set -euo pipefail

export npm_config_registry="https://registry.npmmirror.com"

installer="$(mktemp)"
trap 'rm -f "$installer"' EXIT

curl -fsSL --connect-timeout 15 --max-time 120 \
  --proto '=https' --tlsv1.2 \
  --output "$installer" \
  https://openclaw.ai/install-cli.sh

if [[ ! -s "$installer" ]]; then
  echo "OpenClaw installer download was empty." >&2
  exit 65
fi

exec bash "$installer" "$@"
