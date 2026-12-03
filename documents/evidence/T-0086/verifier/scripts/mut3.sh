#!/bin/bash
# M3 again: the compile-safe form (the BUILD text is never matched, so the discovered file wins).
M="$1"; ORIG="$2"
cd "$M/tool/gen" || exit 1
F=lib/src/bdd/suite.dart python3 -I -c '
import os; f=os.environ["F"]; t=open(f).read(); a="  ).firstMatch(text);\n  if (call != null) {"
assert t.count(a)==1; open(f,"w").write(t.replace(a, "  ).firstMatch(\x27\x27);\n  if (call != null) {"))'
echo "=== M3b suite main ignores the BUILD file setup (BUILD text never matched)"
fvm dart test --reporter expanded > /tmp/mc-verify-mut.out 2>&1; echo "  dart test exit=$?"
grep -E "\[E\]" /tmp/mc-verify-mut.out | sed -E 's/^[0-9:]+ \+[0-9]+( ~[0-9]+)? -[0-9]+: //' | sort -u | sed 's/^/  FAILED: /'
cp "$ORIG/lib/src/bdd/suite.dart" lib/src/bdd/suite.dart
diff -r -x .dart_tool "$ORIG" . && echo "scratch copy identical to the clean tool/gen again"
