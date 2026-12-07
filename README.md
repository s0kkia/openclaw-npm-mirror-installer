# OpenClaw npm mirror installer

A small HTTPS installer wrapper intended for OpenClaw Tray.

It downloads and runs the official installer from `https://openclaw.ai/install-cli.sh`, forwarding all arguments supplied by Tray. The only override is the npm registry `https://registry.npmmirror.com`.

## Configure OpenClaw Tray

In `%LOCALAPPDATA%\\OpenClawTray\\default-config.json`, set these values inside the existing `Gateway` object:

```json
"InstallUrl": "https://raw.githubusercontent.com/s0kkia/openclaw-npm-mirror-installer/main/install-cli.sh",
"Version": "2026.12.2"
```

Do not replace the whole configuration file; change only these two properties and preserve the other Gateway settings.

**Important:** the repository must be public so the isolated WSL distro can download the raw script without GitHub authentication.

The wrapper forwards arguments such as `--version` unchanged to the official installer.
