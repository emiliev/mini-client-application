#!/bin/bash
# T-0093 gate (c) oracle: stock `fvm flutter build bundle` of app/mini_client per environment.
#   stock.sh <clone> <out dir>
C="$1"; OUT="$2"; SP="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
mkdir -p "$OUT"; cd "$C" || exit 1
fvm dart pub get --offline > "$OUT/pubget.log" 2>&1 || { echo "pub get failed"; exit 1; }
for env in dev e2e perf; do
  mkdir -p app/mini_client/assets && cp "tool/bazel/config/$env.json" app/mini_client/assets/app_config.json
  (cd app/mini_client && rm -rf build && fvm flutter build bundle > "$OUT/bundle-$env.log" 2>&1); echo "bundle $env rc=$?"
  fa=app/mini_client/build/flutter_assets
  python3 -I "$SP/decode_manifest.py" "$fa/AssetManifest.bin" > "$OUT/AssetManifest-$env.txt"
  python3 -I -c "import json,sys; print(json.dumps(json.load(open(sys.argv[1])), sort_keys=True, indent=1))" "$fa/FontManifest.json" > "$OUT/FontManifest-$env.txt"
done
rm -rf app/mini_client/build app/mini_client/assets/app_config.json
git status --short | wc -l | sed 's/^/dirty files: /'
