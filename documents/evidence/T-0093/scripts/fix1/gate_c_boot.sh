#!/bin/bash
# T-0093 fix round: gate (c) (the sim app's bundle per environment vs stock `flutter build bundle` and vs the
# first round's before-set) and gate (f) part 2 (the Bazel-built app boots on mc-T-0093-engineer, deleted after).
set -uo pipefail
W=${MC_WORKTREE:-${MC_WORKTREE:?}}
F="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SP="$(dirname "$F")"
OB=/tmp/mc-ob-T-0093-fix-gates
E=$W/documents/evidence/T-0093
O=$E/fix1/gate-c; mkdir -p "$O" "$E/fix1/boot"
T=/tmp/mc-T-0093-fix-c; rm -rf "$T"; mkdir -p "$T"
cd "$W" || exit 1
B() { "$W/tool/bazelw" "--output_base=$OB" "$@" --curses=no --color=no --noshow_progress; }
same() { cmp -s "$1" "$2" && echo IDENTICAL || echo DIFFERS; }
{
  echo "# T-0093-AC3 gate (c), re-run on the merged tree ($(git rev-parse --short HEAD))"
  for env in dev e2e perf; do
    B build --config=sim "--//tool/bazel/config:env=$env" //app/mini_client:mini_client_ios > "$T/sim-$env.log" 2>&1 || { echo "$env: build FAILED"; tail -20 "$T/sim-$env.log"; continue; }
    d="$(mktemp -d)"; (cd "$d" && unzip -q "$W/bazel-bin/app/mini_client/mini_client_ios.ipa")
    fa="$(find "$d" -type d -name flutter_assets | head -1)"
    (cd "$fa" && find . -type f | sed 's#^\./##' | sort) > "$T/assets-$env.txt"
    python3 -I "$SP/decode_manifest.py" "$fa/AssetManifest.bin" > "$T/AssetManifest-$env.txt"
    python3 -I -c "import json,sys; print(json.dumps(json.load(open(sys.argv[1])), sort_keys=True, indent=1))" "$fa/FontManifest.json" > "$T/FontManifest-$env.txt"
    cp "$fa/assets/app_config.json" "$T/app_config-$env.json"
    rm -rf "$d"
    echo "$env AssetManifest: vs stock $(same "$E/stock/AssetManifest-$env-flutter-build-bundle.txt" "$T/AssetManifest-$env.txt"), vs before $(same "$E/before/AssetManifest-$env.txt" "$T/AssetManifest-$env.txt") ($(wc -l < "$T/AssetManifest-$env.txt" | tr -d ' ') lines)"
    echo "$env FontManifest: vs stock $(same "$E/stock/FontManifest-$env-flutter-build-bundle.txt" "$T/FontManifest-$env.txt"), vs before $(same "$E/before/FontManifest-$env.txt" "$T/FontManifest-$env.txt")"
    echo "$env app_config.json vs before: $(same "$E/before/app_config-$env.json" "$T/app_config-$env.json")"
    echo "$env bundled files vs before: $(same "$E/before/assets-$env.txt" "$T/assets-$env.txt") ($(wc -l < "$T/assets-$env.txt" | tr -d ' ') files)"
  done
} > "$O/T-0093-AC3_gate_c_rerun.txt" 2>&1
cat "$O/T-0093-AC3_gate_c_rerun.txt"

# Boot: the dev app from the last build is e2e/perf; rebuild dev, then the same steps as boot.sh.
SIM=mc-T-0093-engineer; UDID=""
xcrun simctl list devices > "$T/simctl-before.txt"
cleanup() { if [[ -n "$UDID" ]]; then xcrun simctl shutdown "$UDID" >/dev/null 2>&1; xcrun simctl delete "$UDID" && echo "deleted $SIM ($UDID)"; fi; }
trap cleanup EXIT
{
  B build --config=sim --//tool/bazel/config:env=dev //app/mini_client:mini_client_ios > "$T/boot-build.log" 2>&1 || { echo "build failed"; exit 1; }
  grep -E 'Build completed' "$T/boot-build.log"
  work="$(mktemp -d)"; (cd "$work" && unzip -q "$W/bazel-bin/app/mini_client/mini_client_ios.ipa")
  APP="$(find "$work/Payload" -maxdepth 1 -name '*.app' | head -1)"
  BID="$(/usr/libexec/PlistBuddy -c 'Print :CFBundleIdentifier' "$APP/Info.plist")"
  echo "app: $(basename "$APP"), bundle id $BID"
  UDID="$(xcrun simctl create "$SIM" "iPhone 17 Pro" com.apple.CoreSimulator.SimRuntime.iOS-26-2)" || exit 3
  echo "created $SIM"
  xcrun simctl boot "$UDID" && xcrun simctl bootstatus "$UDID" -b > /dev/null
  xcrun simctl install "$UDID" "$APP" && echo "installed"
  xcrun simctl launch "$UDID" "$BID" > /dev/null && echo "launched"
  sleep 12
  services="$(xcrun simctl spawn "$UDID" launchctl list)"
  if grep -qF "$BID" <<< "$services"; then echo "running after 12 s: yes"; else echo "running after 12 s: NO"; fi
  xcrun simctl io "$UDID" screenshot "$E/fix1/boot/boot-dev.png" >/dev/null 2>&1
  sips -Z 1200 "$E/fix1/boot/boot-dev.png" >/dev/null 2>&1
  echo "screenshot: boot-dev.png ($(sips -g pixelHeight "$E/fix1/boot/boot-dev.png" | awk '/pixelHeight/{print $2}') px high)"
  rm -rf "$work"
  cleanup; UDID=""
  xcrun simctl list devices > "$T/simctl-after.txt"
  echo "simctl list before vs after: $(same "$T/simctl-before.txt" "$T/simctl-after.txt")"
  echo "simulators named mc-T-0093* now: $(xcrun simctl list devices | grep -c 'mc-T-0093')"
} > "$E/fix1/boot/boot.txt" 2>&1
cat "$E/fix1/boot/boot.txt"
