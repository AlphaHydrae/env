# Shared host environment computation for ZSH prompt and tmux status bar.
#
# Reads:
#   HOST_ENVIRONMENT_FILE  – explicit path to env file (optional)
#   Falls back to: $HOME/.host-environment, then /etc/.host-environment
#
# host_environment_info outputs (pipe-delimited, single line):
#   bg_color|fg_color|label
#
# host_environment_vm_name outputs the name of the virtual machine this runs in,
# when the label is "vm-<name>". The user is shown with it, in a badge of its own
# that replaces the usual context, so host_environment_info outputs nothing.
#
# Nothing is output if no environment file is found or it is empty.

# The background color of the virtual machine badge (256-color palette).
HOST_ENVIRONMENT_VM_COLOR=208

# Outputs the label in the environment file, if it is valid.
host_environment_label() {
  local host_environment_file

  if [ -n "$HOST_ENVIRONMENT_FILE" ]; then
    host_environment_file="$HOST_ENVIRONMENT_FILE"
  elif [ -f "$HOME/.host-environment" ]; then
    host_environment_file="$HOME/.host-environment"
  elif [ -f "/etc/.host-environment" ]; then
    host_environment_file="/etc/.host-environment"
  fi

  [ ! -f "$host_environment_file" ] && return

  # Read a single label from the first line and normalize surrounding whitespace.
  local label
  label="$(head -n 1 "$host_environment_file" | tr -d '\r' | sed -E 's/^[[:space:]]+|[[:space:]]+$//g')"
  [ -z "$label" ] && return

  # Keep the format strict so consumers can safely parse one symbolic token.
  if ! printf '%s' "$label" | grep -Eq '^[A-Za-z0-9_-]+$'; then
    return
  fi

  printf '%s\n' "$label"
}

host_environment_vm_name() {
  local label
  label="$(host_environment_label)"

  if [ "${label#vm-}" != "$label" ]; then
    printf '%s\n' "${label#vm-}"
  fi
}

host_environment_info() {
  local label
  label="$(host_environment_label)"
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
