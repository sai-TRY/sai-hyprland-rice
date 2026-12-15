#!/usr/bin/env bash
# Optional SpoofDPI proxy toggle. Nothing runs unless you call `on` or `toggle`.
set -euo pipefail

PIDFILE="${XDG_RUNTIME_DIR:-/tmp}/spoofdpi.pid"
LOG="${XDG_RUNTIME_DIR:-/tmp}/spoofdpi.log"
PROXY="http://127.0.0.1:8080"
# Override if you need e.g. SPOOFDPI_CMD="sudo spoofdpi serve".
SPOOFDPI_CMD="${SPOOFDPI_CMD:-spoofdpi serve}"
PROXY_VARS=(http_proxy https_proxy HTTP_PROXY HTTPS_PROXY)

is_running() {
    [ -f "$PIDFILE" ] && kill -0 "$(cat "$PIDFILE")" 2>/dev/null
}

set_proxy_env() {
    local value="$1"
    if ! command -v hyprctl >/dev/null 2>&1; then
        echo "hyprctl not found; proxy env was not changed for the running session." >&2
        return
    fi
    local v
    for v in "${PROXY_VARS[@]}"; do
        hyprctl setenv "$v" "$value" >/dev/null 2>&1 || true
    done
}

turn_on() {
    if is_running; then
        echo "SpoofDPI is already running (PID $(cat "$PIDFILE"))."
        return
    fi
    if ! command -v spoofdpi >/dev/null 2>&1; then
        echo "spoofdpi is not installed." >&2
        exit 1
    fi
    # shellcheck disable=SC2086
    nohup $SPOOFDPI_CMD >"$LOG" 2>&1 &
    echo $! >"$PIDFILE"
    set_proxy_env "$PROXY"
    echo "SpoofDPI started (PID $(cat "$PIDFILE")); proxy set to $PROXY."
    echo "Log: $LOG"
}

turn_off() {
    if is_running; then
        local pid
        pid="$(cat "$PIDFILE")"
        kill "$pid" 2>/dev/null || sudo kill "$pid" 2>/dev/null || true
        rm -f "$PIDFILE"
        echo "SpoofDPI stopped."
    else
        echo "SpoofDPI was not running."
    fi
    set_proxy_env ""
    echo "Proxy variables cleared for the running Hyprland session."
}

case "${1:-toggle}" in
    on) turn_on ;;
    off) turn_off ;;
    toggle) is_running && turn_off || turn_on ;;
    status)
        if is_running; then
            echo "SpoofDPI is running (PID $(cat "$PIDFILE"))."
        else
            echo "SpoofDPI is not running."
        fi
        ;;
    *)
        echo "Usage: $0 {on|off|toggle|status}" >&2
        exit 2
        ;;
esac
