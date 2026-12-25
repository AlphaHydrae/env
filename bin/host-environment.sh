# Shared host environment computation for ZSH prompt and tmux status bar.
#
# Reads:
#   HOST_ENVIRONMENT_FILE  – explicit path to env file (optional)
#   Falls back to: $HOME/.host-environment, then /etc/.host-environment
#
# host_environment_info outputs (pipe-delimited, single line):
#   bg_color|fg_color|label
#
# host_environment_vm_context outputs where this runs in a virtual machine, when
# the label is "vm-<name>": "<name>" for the machine's main user, named on the
# second line of the file, and "<user>@<name>" for any other user, or if the file
# names no main user. It is shown in a badge of its own that replaces the usual
# context, so host_environment_info outputs nothing.
#
# Nothing is output if no environment file is found or it is empty.

# The background color of the virtual machine badge (256-color palette).
HOST_ENVIRONMENT_VM_COLOR=208

# Outputs a line of the environment file (by number), if it is valid.
host_environment_line() {
  local host_environment_file

  if [ -n "$HOST_ENVIRONMENT_FILE" ]; then
    host_environment_file="$HOST_ENVIRONMENT_FILE"
  elif [ -f "$HOME/.host-environment" ]; then
    host_environment_file="$HOME/.host-environment"
  elif [ -f "/etc/.host-environment" ]; then
    host_environment_file="/etc/.host-environment"
  fi

  [ ! -f "$host_environment_file" ] && return

  # Normalize surrounding whitespace.
  local value
  value="$(sed -n "${1}p" "$host_environment_file" | tr -d '\r' | sed -E 's/^[[:space:]]+|[[:space:]]+$//g')"
  [ -z "$value" ] && return

  # Keep the format strict so consumers can safely parse one symbolic token.
  if ! printf '%s' "$value" | grep -Eq '^[A-Za-z0-9_-]+$'; then
    return
  fi

  printf '%s\n' "$value"
}

host_environment_vm_context() {
  local label current_user
  label="$(host_environment_line 1)"
  [ "${label#vm-}" = "$label" ] && return

  current_user="$(id -un)"
  if [ "$current_user" = "$(host_environment_line 2)" ]; then
    printf '%s\n' "${label#vm-}"
  else
    printf '%s\n' "${current_user}@${label#vm-}"
  fi
}

host_environment_info() {
  local label
  label="$(host_environment_line 1)"
  [ -z "$label" ] && return
  [ "${label#vm-}" != "$label" ] && return

  local bg=white fg=black
  local normalized
  normalized="$(echo "$label" | tr '[:upper:]' '[:lower:]')"

  # Prefix matching allows values like PROD, PRODUCTION, prod-eu, stg, etc.
  if [ "${normalized#pr}" != "$normalized" ]; then
    bg=red
    fg=white
    label="$(echo "$label" | tr '[:lower:]' '[:upper:]' | sed -E 's/^PR$|^PROD$/PRODUCTION/')"
  elif [ "${normalized#st}" != "$normalized" ]; then
    bg=yellow
    fg=black
  fi

  printf '%s|%s|%s\n' "$bg" "$fg" "$label"
}
