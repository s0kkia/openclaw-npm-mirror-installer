#!/usr/bin/env bash
# OpenClaw Tray installer wrapper.
# Keep the official OpenClaw installer as the source of truth; only change npm registry.
set -euo pipefail

export npm_config_registry="https://registry.npmmirror.com"

echo "[OpenClaw Tray wrapper] active"
echo "[OpenClaw Tray wrapper] npm registry: ${npm_config_registry}"

installer="$(mktemp)"
trap 'rm -f "$installer"' EXIT

echo "[OpenClaw Tray wrapper] downloading official installer"
curl -fsSL --connect-timeout 15 --max-time 120 \
  --proto '=https' --tlsv1.2 \
  --output "$installer" \
  https://openclaw.ai/install-cli.sh

if [[ ! -s "$installer" ]]; then
  echo "[OpenClaw Tray wrapper] ERROR: official installer download was empty" >&2
  exit 65
fi

echo "[OpenClaw Tray wrapper] official installer downloaded; starting it"
set +e
bash "$installer" "$@"
status=$?
set -e

echo "[OpenClaw Tray wrapper] official installer exit code: $status"
exit "$status"
