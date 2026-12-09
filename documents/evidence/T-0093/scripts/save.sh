#!/bin/bash
# T-0093: copy the collections, comparisons and probes into documents/evidence/T-0093 (sanitised, < 200 KB each).
W=${MC_WORKTREE:?}
E=$W/documents/evidence/T-0093
SP="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
san() { sed -E 's#/Users/[^/ ]+/#<home>/#g; s#/private/tmp/[^ ]*#<tmp>#g; s#/tmp/mc-[^ ]*#<tmp>#g'; }
save_set() {  # <src> <dest>
  mkdir -p "$2"
  (cd "$1" && cp lockfile.txt test-targets.txt actions-*.txt AssetManifest-*.txt FontManifest-*.txt assets-*.txt app_config-*.json kernel-summary.txt junit-dirs.txt "$2/")
  grep -E 'Executed|exit=' "$1/test-run.log" > "$2/test-run-summary.txt"
  shasum -a 256 "$1/junit-cases.txt" | awk '{print $1"  junit-cases.txt ('"$(wc -l < "$1/junit-cases.txt" | tr -d ' ')"' lines, every testlogs directory)"}' > "$2/junit-cases.sha256"
  (cd "$2" && rm -f junit-cases.part-* kernel-actions.part-* && split -l 1100 "$1/junit-cases.txt" junit-cases.part- && split -l 2500 "$1/kernel-actions.tsv" kernel-actions.part-)
}
save_set /tmp/mc-T-0093-before/out "$E/before"
save_set /tmp/mc-T-0093-after "$E/after"
mkdir -p "$E/stock" "$E/scripts" "$E/upstream"
for env in dev e2e perf; do cp "/tmp/mc-T-0093-stock/AssetManifest-$env.txt" "$E/stock/AssetManifest-$env-flutter-build-bundle.txt"; cp "/tmp/mc-T-0093-stock/FontManifest-$env.txt" "$E/stock/FontManifest-$env-flutter-build-bundle.txt"; done
san < /tmp/mc-T-0093-compare.txt > "$E/T-0093-AC3_gates_a_c_compare.txt"
cp /tmp/mc-T-0093-counts.md "$E/T-0093-AC6_action_counts.md"
san < /tmp/mc-T-0093-candidates.txt > "$E/upstream/candidates_at_target.txt"
san < /tmp/mc-T-0093-u0001/run.log > "$E/upstream/u0001_run_v044.txt"
{ echo "# U-0006 reproduction: mini-client at the branch HEAD with the defaults restored (no repo_env, dart 3.14.2), fresh output base"
  grep -E 'scanner failed|exit 137|Error in fail' /tmp/mc-T-0093-u0006/mc.log | san | head -12
  echo; echo "# minimal: the fetched runtime on the fetched scanner"
  echo "dartaotruntime (3.14.2, prebuilt scanner archive) scanner --help -> rc=137 (killed, no output)"
  echo "dartaotruntime 3.14.2 (rules_dart_tools_3_14_2_macos-arm64) kernel_link.aot --help -> rc=137; its Mach-O kernel_launcher -> runs"
  echo "Dart 3.14.2 SDK: \`dart compile aot-snapshot\` writes a Mach-O snapshot; its dartaotruntime runs it -> rc=0"
  echo "Dart 3.13.5 SDK dartaotruntime + the rules' source-built ELF scanner -> rc=0 (prints a verdict)"
  file /tmp/mc-ob-T-0093-eng/external/ai_rules_dart++dart+dart_pub_scanner/scanner | san
} > "$E/upstream/u0006_macos_scanner_killed.txt"
# The scripts are copied by export_scripts.py, never through san(): they must still run
# (fix round item 7). Paths become ${MC_WORKTREE:?} and ${MC_SCRATCH:?}.
python3 -I "$SP/export_scripts.py"
find "$E" -size +200k
grep -rl '/Users/' "$E" | head -3
du -sk "$E"
