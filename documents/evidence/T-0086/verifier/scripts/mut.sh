#!/bin/bash
# mut.sh <scratch copy root> <clean tool/gen>: revert one behaviour at a time in the scratch
# copy of tool/gen and show which T-0086-AC1_* tests fail.
M="$1"; ORIG="$2"
cd "$M/tool/gen" || exit 1
mut() { # name, file, old, new
  local name=$1 f=$2
  F="$f" A="$3" B="$4" python3 -I -c 'import os; f=os.environ["F"]; t=open(f).read(); a=os.environ["A"]; assert t.count(a)==1, "mutation anchor not unique in "+f; open(f,"w").write(t.replace(a, os.environ["B"]))' || { echo "=== $name: ANCHOR FAILED"; return; }
  echo "=== $name"
  fvm dart test --reporter expanded > /tmp/mc-verify-mut.out 2>&1; echo "  dart test exit=$?"
  grep -E "\[E\]" /tmp/mc-verify-mut.out | sed -E 's/^[0-9:]+ \+[0-9]+( ~[0-9]+)? -[0-9]+: //' | sort -u | sed 's/^/  FAILED: /'
  tail -1 /tmp/mc-verify-mut.out | sed 's/^/  /'
  cp "$ORIG/$f" "$f"
}
mut "M1 unowned guard removed (every pattern match counts as provably generated)" lib/src/workspace.dart \
  'bool provablyGenerated(String pkgDir, String rel) {' 'bool provablyGenerated(String pkgDir, String rel) {
  return true;'
mut "M2 STALE never reported (byte comparison always equal)" lib/src/gen.dart \
  '    } else if (!_same(a, b)) {' '    } else if (false) {'
mut "M3 suite main ignores the BUILD file setup (always the discovered file)" lib/src/bdd/suite.dart \
  '  if (call != null) {
    final declared' '  if (false) {
    final declared'
mut "M4 root resolution never refreshed" lib/src/gen.dart \
  '  final cfg = File(p.join(root, '"'"'.dart_tool'"'"', '"'"'package_config.json'"'"'));
  if (!cfg.existsSync()) return true;' '  final cfg = File(p.join(root, '"'"'.dart_tool'"'"', '"'"'package_config.json'"'"'));
  if (!cfg.existsSync()) return true;
  return false;'
mut "M5 generator outputs outside the patterns dropped silently" lib/src/gen.dart \
  '      if (rejected.isNotEmpty) {' '      if (false) {'
mut "M6 --check compares nothing (findings ignored)" lib/src/gen.dart \
  '    if (findings.isEmpty) {' '    if (true) {'
