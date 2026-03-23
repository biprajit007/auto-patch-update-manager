#!/usr/bin/env bash
set -euo pipefail
CONFIG_FILE="${1:-./config.env}"
[[ -f "$CONFIG_FILE" ]] && source "$CONFIG_FILE"
LOG_FILE="${LOG_FILE:-./update.log}"
DRY_RUN="${DRY_RUN:-true}"
mkdir -p "$(dirname "$LOG_FILE")"
log(){ echo "[$(date '+%F %T')] $*" | tee -a "$LOG_FILE"; }
notify(){ local msg="$1"; log "notify: $msg"; [[ -n "${TELEGRAM_BOT_TOKEN:-}" && -n "${TELEGRAM_CHAT_ID:-}" ]] && log "telegram stub configured"; [[ -n "${EMAIL_TO:-}" ]] && log "email stub configured for $EMAIL_TO"; }
run_cmd(){ if [[ "$DRY_RUN" == "true" ]]; then log "DRY RUN: $*"; else eval "$@"; fi }
if command -v apt-get >/dev/null; then
  log 'Detected apt'; run_cmd 'sudo apt-get update'; run_cmd 'sudo DEBIAN_FRONTEND=noninteractive apt-get -y upgrade';
elif command -v yum >/dev/null; then
  log 'Detected yum'; run_cmd 'sudo yum makecache'; run_cmd 'sudo yum -y update';
else
  log 'Unsupported package manager'; exit 1
fi
notify "Patch job completed on $(hostname)"
