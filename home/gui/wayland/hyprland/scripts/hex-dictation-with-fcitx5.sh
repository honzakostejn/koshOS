#!/usr/bin/env bash
set -euo pipefail

STATE_DIR="${XDG_RUNTIME_DIR:-/tmp}/hex-dictation"
LOCK_FILE="$STATE_DIR/lock"
STATE_FILE="$STATE_DIR/state"
SETTLE_SECONDS="0.25"
IDLE_TIMEOUT_SECONDS=60

mode="${1:-}"
case "$mode" in
  start | stop) ;;
  *)
    echo "Usage: $0 <start|stop>" >&2
    exit 2
    ;;
esac

mkdir -p "$STATE_DIR"

restore_fcitx5() {
  systemctl --user start fcitx5-daemon >/dev/null 2>&1 || true
}

hex_capture_is() {
  local expected="$1" status
  status="$(hex status --json 2>/dev/null)" || return 1
  jq -e --arg expected "$expected" '.capture.state == $expected' >/dev/null 2>&1 <<<"$status"
}

hex_is_idle() {
  local status
  status="$(hex status --json 2>/dev/null)" || return 1
  jq -e '.capture.state == "idle" and .capture.pending_jobs == 0' >/dev/null 2>&1 <<<"$status"
}

exec 9>"$LOCK_FILE"

if [[ "$mode" == start ]]; then
  flock -w 90 9 || exit 1

  if [[ -e "$STATE_FILE" ]]; then
    if hex_capture_is recording; then
      exit 0
    fi
    rm -f "$STATE_FILE"
  fi

  trap 'rm -f "$STATE_FILE"; restore_fcitx5' EXIT
  trap 'exit 1' INT TERM

  # fcitx5 must drop zwp_input_method_v2 before Hex starts
  systemctl --user stop fcitx5-daemon >/dev/null 2>&1 || true
  sleep 0.1
  if ! hex dictation start >/dev/null 2>&1; then
    exit 1
  fi
  printf 'dictating\n' >"$STATE_FILE"
  trap - EXIT INT TERM
  exit 0
fi

# Short taps can release before start publishes its state
has_state=0
for _ in 1 2 3 4 5 6; do
  flock -w 90 9 || exit 1
  if [[ -e "$STATE_FILE" ]]; then
    has_state=1
    break
  fi
  flock -u 9
  sleep 0.1
done

if [[ "$has_state" != 1 ]]; then
  exit 0
fi

trap 'rm -f "$STATE_FILE"; restore_fcitx5' EXIT
trap 'exit 1' INT TERM

if ! hex dictation stop >/dev/null 2>&1; then
  # Service already gone means nothing to wait for
  if ! hex status --json >/dev/null 2>&1; then
    exit 0
  fi
fi

deadline=$((SECONDS + IDLE_TIMEOUT_SECONDS))
while ((SECONDS < deadline)); do
  if hex_is_idle; then
    break
  fi
  sleep 0.1
done

# Let Hex finish destroying its input method before fcitx5 starts
sleep "$SETTLE_SECONDS"
restore_fcitx5
rm -f "$STATE_FILE"
trap - EXIT INT TERM
exit 0
