#!/bin/bash
# Which (mnemonic, configuration, label, first output) rows of the configured graph changed between the trees,
# for the mnemonics whose counts moved (T-0093 fix round items 2 and 6). Analysis only.
#   labeldiff.sh <before tree> <before ob> <after tree> <after ob> <out dir>
set -uo pipefail
BZW=${MC_WORKTREE:-${MC_WORKTREE:?}}/tool/bazelw
F="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
OUT="$5"; mkdir -p "$OUT"
MN='Dart.*|Flutter.*|Symlink|FileWrite|RunfilesTree|SourceSymlinkManifest|RepoMappingManifest'
one() {  # one <tree> <ob> <name>
  cd "$1" || exit 1
  "$BZW" "--output_base=$2" aquery --noshow_progress "mnemonic(\"^($MN)\$\", deps(tests(//...)))" --output=jsonproto > "$OUT/$3-test.json" 2>/dev/null
  "$BZW" "--output_base=$2" aquery --noshow_progress --config=sim "mnemonic(\"^($MN)\$\", deps(//app/mini_client:mini_client_ios))" --output=jsonproto > "$OUT/$3-app.json" 2>/dev/null
  "$BZW" "--output_base=$2" shutdown >/dev/null 2>&1
}
one "$1" "$2" before
one "$3" "$4" after
for g in test app; do
  python3 -I "$F/labeldiff.py" "$OUT/before-$g.json" "$OUT/after-$g.json" > "$OUT/diff-$g.txt"
done
: keep the json
cat "$OUT"/diff-*.txt
