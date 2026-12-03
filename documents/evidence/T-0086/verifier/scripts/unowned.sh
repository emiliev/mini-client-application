#!/bin/bash
# unowned.sh <probe tree> <clean tree>: item 5. Plant a hand-written file whose name matches
# a generated pattern; run --check and write mode for the package and for --all; show
# what was reported and whether the file survived.
T="$1"; REF="$2"
cd "$T" || exit 1
restore() { for d in "$@"; do rsync -a --delete --exclude .dart_tool --exclude build "$REF/$d/" "$T/$d/"; done; }
clean() { for d in "$@"; do if diff -rq -x .dart_tool -x build "$REF/$d" "$T/$d" >/dev/null; then echo "  restored: $d identical to the clean tree"; else echo "  NOT RESTORED: $d"; diff -rq -x .dart_tool -x build "$REF/$d" "$T/$d"; fi; done; }
plant() { mkdir -p "$(dirname "$1")"; printf '%b' "$2" > "$1"; }
HAND='// hand-written, keep me\nvoid verifierProbe() {}\n'
FAKE='// GENERATED CODE - DO NOT MODIFY BY HAND\n// (actually hand-written: a faked header)\nvoid verifierProbe() {}\n'
run() { # label, file, scope...
  local label=$1 f=$2; shift 2
  local sum; sum=$(shasum "$f" | cut -c1-12)
  for mode in --check write; do
    if [[ $mode == write ]]; then tool/gen.sh "$@" > /tmp/mc-verify-unowned.out 2>&1; else tool/gen.sh --check "$@" > /tmp/mc-verify-unowned.out 2>&1; fi
    local rc=$?
    local state="kept"; [[ -f $f ]] || state="DELETED"
    [[ -f $f && $(shasum "$f" | cut -c1-12) != "$sum" ]] && state="OVERWRITTEN"
    echo "  $mode $* -> exit=$rc, file $state"
    grep -E "^(UNOWNED|ORPHAN|STALE|MISSING|GEN_CHECK|Run tool)" /tmp/mc-verify-unowned.out | sed 's/^/      /'
    grep -E "^GEN " /tmp/mc-verify-unowned.out | grep -v "wrote 0, unchanged [0-9]*, removed 0" | sed 's/^/      /'
    [[ -f $f ]] || plant "$f" "$CONTENT"
  done
}
case_() { # label, pkg, rel, content
  local label=$1 pkg=$2 rel=$3; CONTENT=$4
  echo "=== $label: $pkg/$rel"
  plant "$pkg/$rel" "$CONTENT"
  run "$label" "$pkg/$rel" "$pkg"
  run "$label" "$pkg/$rel" --all
  restore "$pkg"; clean "$pkg"
}
S=feature/store/store_home
N=utility/mc_prelude
case_ "1 hand-written test in test/feature (no sibling .feature)" $S test/feature/manual_widget_test.dart "$HAND"
case_ "2 l10n look-alike" $S lib/src/l10n/foo_l10n_ext.dart "$HAND"
case_ "3 l10n extension named after the package's l10n file" $S lib/src/l10n/store_home_l10n_ext.dart "$HAND"
case_ "4 stray .g.dart no part directive names" $S lib/src/notes.g.dart "$HAND"
case_ "5 stray .g.dart in a package with no generator at all" $N lib/src/notes.g.dart "$HAND"
case_ "6 hand-written file with a faked GENERATED CODE header" $S lib/src/helpers.g.dart "$FAKE"
case_ "7 hand-written injectable-looking config without @InjectableInit" $S lib/src/di/manual.config.dart "$HAND"
case_ "8 hand-written bdd_test_main.dart in a package without .feature files" $N test/feature/bdd_test_main.dart "$HAND"
echo "=== done"
