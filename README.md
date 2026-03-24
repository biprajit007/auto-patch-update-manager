# auto-patch-update-manager

A Bash helper for running package updates on apt or yum based systems, with optional notification stubs and a dry-run mode enabled by default.

## Key features

- Auto-detects apt-get or yum
- Uses DRY_RUN=true by default
- Writes timestamped logs
- Contains stub hooks for Telegram and email notifications

## Project structure

- `auto_patch_update.sh` — Main update script
- `README.md` — Project documentation

## Requirements

- Bash
- A Linux host with apt-get or yum
- sudo privileges when DRY_RUN=false

## Setup

```bash
git clone https://github.com/biprajit007/auto-patch-update-manager.git
cd auto-patch-update-manager
chmod +x auto_patch_update.sh
```

## Usage

### config.env

```ini
LOG_FILE=./update.log
DRY_RUN=true
TELEGRAM_BOT_TOKEN=
TELEGRAM_CHAT_ID=
EMAIL_TO=
```

### Run with the default config path

```bash
./auto_patch_update.sh config.env
```

## Notes

- Notification functions only log that Telegram or email is configured; they do not currently send messages.
- When DRY_RUN=false the script will execute system package manager commands with sudo.

## Safety notes

- Keep DRY_RUN=true while validating on a new server.
- Review package manager output before allowing automated upgrades in production.

## Limitations / next improvements

- Supports only apt-get and yum detection
- No reboot handling or package allow/block lists
- Notifications are placeholders rather than full integrations
