#!/bin/bash
# T-0093: gates (a) and (c), before (8da1b00d) vs after (the branch), and (c) against stock Flutter.
B=/tmp/mc-T-0093-before/out; A=/tmp/mc-T-0093-after; S=/tmp/mc-T-0093-stock
same() { cmp -s "$1" "$2" && echo IDENTICAL || echo DIFFERS; }
echo "# T-0093-AC3 gate (a): test targets and JUnit cases (every testlogs directory)"
echo "test targets: $(same "$B/test-targets.txt" "$A/test-targets.txt") ($(wc -l < "$B/test-targets.txt" | tr -d ' ') before, $(wc -l < "$A/test-targets.txt" | tr -d ' ') after)"
echo "JUnit cases (target, name, status): $(same "$B/junit-cases.txt" "$A/junit-cases.txt") ($(wc -l < "$B/junit-cases.txt" | tr -d ' ') before, $(wc -l < "$A/junit-cases.txt" | tr -d ' ') after)"
cmp -s "$B/junit-cases.txt" "$A/junit-cases.txt" || diff "$B/junit-cases.txt" "$A/junit-cases.txt" | head -30
echo "non-ok cases after: $(awk -F'\t' '$3 != "ok"' "$A/junit-cases.txt" | wc -l | tr -d ' ')"
echo "## testlogs directories, before"; sed 's/^/  /' "$B/junit-dirs.txt"
echo "## testlogs directories, after"; sed 's/^/  /' "$A/junit-dirs.txt"
grep -E 'Executed|exit=' "$A/test-run.log"
echo
echo "# T-0093-AC3 gate (c): the app bundle per environment"
for env in dev e2e perf; do
  echo "$env AssetManifest: after vs stock $(same "$S/AssetManifest-$env.txt" "$A/AssetManifest-$env.txt"), after vs before $(same "$B/AssetManifest-$env.txt" "$A/AssetManifest-$env.txt") ($(wc -l < "$A/AssetManifest-$env.txt" | tr -d ' ') keys)"
  echo "$env FontManifest: after vs stock $(same "$S/FontManifest-$env.txt" "$A/FontManifest-$env.txt"), after vs before $(same "$B/FontManifest-$env.txt" "$A/FontManifest-$env.txt")"
  echo "$env assets/app_config.json: after vs before $(same "$B/app_config-$env.json" "$A/app_config-$env.json")"
  echo "$env bundled files: after vs before $(same "$B/assets-$env.txt" "$A/assets-$env.txt") ($(wc -l < "$A/assets-$env.txt" | tr -d ' ') files)"
  cmp -s "$B/assets-$env.txt" "$A/assets-$env.txt" || diff "$B/assets-$env.txt" "$A/assets-$env.txt" | sed 's/^/    /' | head -10
done
echo
echo "# lockfile: $(cat "$B/lockfile.txt") before; $(cat "$A/lockfile.txt") after"
