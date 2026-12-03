#!/bin/bash
# T-0086-AC7: actions per mnemonic for B1 to B4 (aquery summaries, as T-0084
# counted them). Usage: action_counts.sh <tree> <output base> <out dir>
set -u
T="$1"; OB="$2"; OUT="$3"
mkdir -p "$OUT"
cd "$T" || exit 2
B=(tool/bazelw --output_base="$OB")
"${B[@]}" aquery --config=sim --lockfile_mode=error 'deps(//app/mini_client:mini_client_ios)' --output=summary > "$OUT/B1.txt" 2> "$OUT/B1.err"; echo "B1 $?"
"${B[@]}" aquery --config=device --lockfile_mode=error 'deps(//app/mini_client:__mini_client_ios_app_framework)' --output=summary > "$OUT/B2.txt" 2> "$OUT/B2.err"; echo "B2 $?"
"${B[@]}" aquery --output_groups=+dart_analyze,+dart_format --lockfile_mode=error 'tests(//...)' --output=summary > "$OUT/B3.txt" 2> "$OUT/B3.err"; echo "B3 $?"
"${B[@]}" aquery --config=lint --lockfile_mode=error 'set(//...)' --output=summary > "$OUT/B4.txt" 2> "$OUT/B4.err"; echo "B4 $?"
