#!/bin/bash
# T-0093 gate (f), part 2: the Bazel-built app (--config=sim) boots on a task-owned simulator.
# Creates mc-T-0093-engineer, installs bazel-bin's mini_client_ios.ipa, launches it, screenshots it,
# and always deletes the simulator.
set -uo pipefail
W=<home>/projects/flutter/mini-client/.claude/worktrees/agent-a6776df9002928839
E=$W/documents/evidence/T-0093/boot
mkdir -p "$E"
cd "$W" || exit 1
SIM=mc-T-0093-engineer
UDID=""
cleanup() {
  if [[ -n "$UDID" ]]; then
    xcrun simctl shutdown "$UDID" >/dev/null 2>&1
    xcrun simctl delete "$UDID" && echo "deleted $SIM ($UDID)"
  fi
}
trap cleanup EXIT
tool/bazelw --output_base=/tmp/mc-ob-T-0093-eng build --config=sim --//tool/bazel/config:env=dev --curses=no --color=no --noshow_progress //app/mini_client:mini_client_ios > "$E/build.log" 2>&1 || { echo "build failed"; exit 1; }
grep -E 'Build completed|\.ipa' "$E/build.log"
work="$(mktemp -d)"; (cd "$work" && unzip -q "$W/bazel-bin/app/mini_client/mini_client_ios.ipa")
APP="$(find "$work/Payload" -maxdepth 1 -name '*.app' | head -1)"
BID="$(/usr/libexec/PlistBuddy -c 'Print :CFBundleIdentifier' "$APP/Info.plist")"
echo "app: $(basename "$APP"), bundle id $BID"
UDID="$(xcrun simctl create "$SIM" "iPhone 17 Pro" com.apple.CoreSimulator.SimRuntime.iOS-26-2)" || exit 3
echo "created $SIM ($UDID)"
xcrun simctl boot "$UDID" && xcrun simctl bootstatus "$UDID" -b > /dev/null
xcrun simctl install "$UDID" "$APP" && echo "installed"
PID="$(xcrun simctl launch "$UDID" "$BID" | awk '{print $NF}')"
echo "launched pid $PID"
sleep 12
services="$(xcrun simctl spawn "$UDID" launchctl list)"   # captured first: grep -q on a pipe sends SIGPIPE
if grep -qF "$BID" <<< "$services"; then echo "running after 12 s: yes ($(grep -F "$BID" <<< "$services" | head -1 | tr -s '[:space:]' ' '))"; else echo "running after 12 s: NO"; fi
xcrun simctl io "$UDID" screenshot "$E/boot-dev.png" >/dev/null 2>&1
sips -Z 1200 "$E/boot-dev.png" >/dev/null 2>&1
echo "screenshot: boot-dev.png ($(sips -g pixelHeight "$E/boot-dev.png" | awk '/pixelHeight/{print $2}') px high)"
rm -rf "$work"
