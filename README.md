# Auto Patch & Update Manager

Runs package updates for apt/yum with logging and notification stubs.

## Features
- Detects apt or yum
- Central log file
- Dry-run by default
- Telegram/email notification stub hooks via config

## Usage
```bash
cp config.env.example config.env
./auto_patch_update.sh ./config.env
```

## Disclaimer
This tool can change installed packages when `DRY_RUN=false`. Review before running on production systems.
