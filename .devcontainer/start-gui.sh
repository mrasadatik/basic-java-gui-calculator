#!/usr/bin/env bash
set -euo pipefail

log_dir="${HOME}/.cache/gui-calculator"
mkdir -p "$log_dir"
export DISPLAY=:1

start_background() {
  local name="$1"
  shift
  local pid_file="$log_dir/$name.pid"
  local log_file="$log_dir/$name.log"

  if [[ -f "$pid_file" ]] && kill -0 "$(cat "$pid_file")" 2>/dev/null; then
    return
  fi

  nohup "$@" </dev/null >>"$log_file" 2>&1 &
  echo "$!" >"$pid_file"
}

start_background xvfb Xvfb :1 -screen 0 1280x800x24 -nolisten tcp
for attempt in {1..30}; do
  if xdpyinfo -display "$DISPLAY" >/dev/null 2>&1; then
    break
  fi
  if [[ "$attempt" -eq 30 ]]; then
    echo "Xvfb did not become ready; see $log_dir/xvfb.log" >&2
    exit 1
  fi
  sleep 1
done

start_background window-manager openbox
start_background vnc-server x11vnc -display "$DISPLAY" -forever -shared -localhost -rfbport 5900
start_background novnc websockify --web=/usr/share/novnc 0.0.0.0:6080 127.0.0.1:5900
start_background calculator mvn --batch-mode clean javafx:run
