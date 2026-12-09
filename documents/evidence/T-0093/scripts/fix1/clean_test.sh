#!/bin/bash
# T-0093 fix round: a clean `test //...` (fresh output base, no disk cache; the repository cache stays) with a
# JSON execution log, then the case set (gate a) and the executed spawns per mnemonic. Counts only, no timings.
#   clean_test.sh <tree> <output_base> <out dir>
set -uo pipefail
TREE="$1"; OB="$2"; OUT="$3"
SP=${MC_SCRATCH:?}/T-0093-engineer
BZW=${MC_WORKTREE:?}/tool/bazelw
mkdir -p "$OUT"
cd "$TREE" || exit 1
"$BZW" "--output_base=$OB" shutdown >/dev/null 2>&1
rm -rf "$OB"
B() { "$BZW" "--output_base=$OB" "$@" --curses=no --color=no --noshow_progress; }
B query 'tests(//...)' 2>/dev/null | sort > "$OUT/test-targets.txt"
B test --config=cold --keep_going --remote_download_outputs=all \
  "--execution_log_json_file=$OB/../$(basename "$OB")-exec.json" //... > "$OUT/test-run.log" 2>&1
echo "test exit=$?" >> "$OUT/test-run.log"
python3 -I "$SP/junit_reader.py" "$(B info output_path 2>/dev/null)" "$OUT/test-targets.txt" > "$OUT/junit-cases.txt" 2> "$OUT/junit-dirs.txt"
python3 -I "$SP/fix1/spawns.py" "$OB/../$(basename "$OB")-exec.json" > "$OUT/spawns-test-clean.txt"
"$BZW" "--output_base=$OB" shutdown >/dev/null 2>&1
echo done
