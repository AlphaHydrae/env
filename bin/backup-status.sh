# Backup status computation script
#
# Reads:
#   PROMPT_BACKUP_AGE       - set to "off" to disable; "0" to force success
#   PROMPT_BACKUP_DATA_DIR  - path to directory with one file per backup destination,
#                             whose mtime is the last successful backup there
#                             (default: backup in $XDG_STATE_HOME or ~/.local/state)
#
# The oldest file counts, so that a destination that keeps failing is noticed
# even if the others are up to date.
#
# Output:
#   -2  if PROMPT_BACKUP_AGE="0" (override: treat as just backed up)
#   -1  if no backup file found
#   N   days since the oldest of the last backups (integer >= 0)

backup_status() {
  local backup_age="${PROMPT_BACKUP_AGE}"
  local backup_data_dir="${PROMPT_BACKUP_DATA_DIR:-${XDG_STATE_HOME:-$HOME/.local/state}/backup}"

  [ "$backup_age" = "off" ] && return

  if [ "$backup_age" = "0" ]; then
    echo -n "-2"
    return
  fi

  local oldest_timestamp
  # Find oldest backup file mtime using platform-appropriate tooling.
  if command -v gfind >/dev/null 2>&1; then
    oldest_timestamp=$(
      gfind "$backup_data_dir" -type f ! -name '.*' -printf '%T@\n' 2>/dev/null \
        | cut -d. -f1 | sort -n | head -1
    )
  elif [ "$(uname)" = "Darwin" ]; then
    oldest_timestamp=$(
      find "$backup_data_dir" -type f ! -name '.*' \
        -exec stat -f %m {} + 2>/dev/null \
        | sort -n | head -1
    )
  else
    oldest_timestamp=$(
      find "$backup_data_dir" -type f ! -name '.*' \
        -exec stat -c %Y {} + 2>/dev/null \
        | sort -n | head -1
    )
  fi

  if [ -z "$oldest_timestamp" ]; then
    echo -n "-1"
    return
  fi

  local diff_days=$(( ( $(date +%s) - oldest_timestamp ) / 86400 ))

  # Clock skew or future mtimes should not produce a negative day count.
  [ "$diff_days" -lt 0 ] && diff_days=0

  echo -n "$diff_days"
}