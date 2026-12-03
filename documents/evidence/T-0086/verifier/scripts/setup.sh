#!/bin/bash
# setup.sh <probe tree> <clean tree>: item 6, the BDD suite main's setup against the BUILD file.
T="$1"; REF="$2"; K=spike/bdd_sample
cd "$T" || exit 1
OB=/tmp/mc-ob-T-0086-verifier-probe2
bz() { tool/bazelw --output_base=$OB "$@" --lockfile_mode=error > /tmp/mc-verify-setup-bz.out 2>&1; local rc=$?; echo "  bazel $1 exit=$rc"; grep -E "PASSED|FAILED|ERROR:|verifier:|Executed|^  (PASS|FAIL) " /tmp/mc-verify-setup-bz.out | head -12 | sed 's/^/      /'; }
chk() { tool/gen.sh --check $K > /tmp/mc-verify-setup.out 2>&1; echo "  --check exit=$?"; grep -E "^(STALE|MISSING|ORPHAN|UNOWNED|GEN_CHECK|gen:)" /tmp/mc-verify-setup.out | sed 's/^/      /'; grep -A3 "^gen:" /tmp/mc-verify-setup.out | tail -3 | sed 's/^/      /'; }
gen() { tool/gen.sh $K > /tmp/mc-verify-setup.out 2>&1; echo "  gen exit=$?"; grep -E "^(GEN|UNOWNED|gen:)" /tmp/mc-verify-setup.out | sed 's/^/      /'; }
setbuild() { F=$K/BUILD.bazel V="$1" python3 -I -c 'import os,re; f=os.environ["F"]; t=open(f).read(); n=re.sub(r"setup = \"[^\"]+\"", "setup = \""+os.environ["V"]+"\"", t, count=1); assert n!=t; open(f,"w").write(n)'; }
restore() { rsync -a --delete --exclude .dart_tool --exclude build "$REF/$K/" "$T/$K/"; diff -rq -x .dart_tool -x build "$REF/$K" "$T/$K" >/dev/null && echo "  restored: $K identical to the clean tree" || echo "  NOT RESTORED"; }

echo "=== baseline: committed main"; grep -n "setup\|setUpAll" $K/test/feature/bdd_test_main.dart | sed 's/^/      /'
echo "=== A. setup outside test/feature/util/, returning Future<void>"
mkdir -p $K/test/feature/support
cat > $K/test/feature/support/async_env.dart <<'EOF'
import 'package:mc_test_utils/mc_test_utils.dart';

import '../util/greeting_env.dart';

/// Verifier probe: an async setup outside test/feature/util/.
Future<void> bddSetUpAll() async {
  await Future<void>.delayed(Duration.zero);
  McFixtureSets.register('greeting.basic', GreetingDomain.new);
}
EOF
setbuild test/feature/support/async_env.dart
echo " BUILD now declares support/async_env.dart, main not regenerated:"; chk
gen; echo "  regenerated main:"; grep -n "setup\|setUpAll" $K/test/feature/bdd_test_main.dart | sed 's/^/      /'
chk
bz test --nocache_test_results //$K:bdd_test
echo "=== A2. the async setup throws: proves the main awaits and runs it"
F=$K/test/feature/support/async_env.dart python3 -I -c 'import os; f=os.environ["F"]; t=open(f).read(); n=t.replace("  McFixtureSets.register", "  throw StateError(\"verifier: async setup ran\");\n  // ignore: dead_code\n  McFixtureSets.register"); assert n!=t; open(f,"w").write(n)'
bz test --nocache_test_results //$K:bdd_test
echo "=== B. BUILD reverted to util/greeting_env.dart, committed main still imports support/async_env.dart"
F=$K/test/feature/support/async_env.dart python3 -I -c 'import os; f=os.environ["F"]; t=open(f).read(); n=t.replace("  throw StateError(\"verifier: async setup ran\");\n  // ignore: dead_code\n", ""); open(f,"w").write(n)'
setbuild test/feature/util/greeting_env.dart
chk
bz test --nocache_test_results //$K:bdd_test
restore
echo "=== C. BUILD declares the setup, committed main calls none (hand-edited main)"
F=$K/test/feature/bdd_test_main.dart python3 -I -c 'import os; f=os.environ["F"]; t=open(f).read(); n="".join(l for l in t.splitlines(True) if "bdd_setup" not in l); assert n!=t; open(f,"w").write(n)'
grep -n "setup\|setUpAll" $K/test/feature/bdd_test_main.dart | sed 's/^/      /'; echo "      (no setup line left)"
chk
bz test --nocache_test_results //$K:bdd_test
restore
echo "=== D. setup declared outside test/feature/ (macro rule)"
mkdir -p $K/test/support; cp $REF/$K/test/feature/util/greeting_env.dart $K/test/support/env.dart
setbuild test/support/env.dart
chk
bz build //$K:bdd_test
restore
rm -rf $K/test/support $K/test/feature/support
diff -rq -x .dart_tool -x build "$REF/$K" "$T/$K" && echo "  final: $K identical to the clean tree"
echo "=== done"
