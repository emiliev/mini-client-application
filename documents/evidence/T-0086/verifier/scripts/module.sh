#!/bin/bash
# module.sh <probe tree> <clean tree> <fixture> <side>: item 7, one throwaway module through
# mcgen gen, wire, buildgen and tool/gen.sh, built and tested under Bazel, then removed.
T="$1"; REF="$2"; m="$3"; SIDE="$4"
cd "$T" || exit 1
OB=/tmp/mc-ob-T-0086-verifier-$SIDE
P=feature/zz_probe/$m
M=(fvm dart run tool/mcgen/bin/mcgen.dart)
step() { local label=$1; shift; "$@" > /tmp/mc-verify-mod-$m.out 2>&1; local rc=$?; echo "- exit=$rc: $label"; tail -3 /tmp/mc-verify-mod-$m.out | sed 's/^/    /'; }
mkdir -p $P; cp tool/mcgen/test/fixtures/$m/mcgen.yaml $P/mcgen.yaml
step "mcgen gen $m" "${M[@]}" gen $m
step "mcgen wire $P" "${M[@]}" wire $P
step "mcgen buildgen $P" "${M[@]}" buildgen $P
step "tool/gen.sh $P" tool/gen.sh $P
step "tool/gen.sh --check $P" tool/gen.sh --check $P
echo "- files: $(find $P -type f -not -path '*/.dart_tool/*' | wc -l | tr -d ' '), generated (pattern): $(cd $P && find lib test -type f \( -name '*.g.dart' -o -name '*.freezed.dart' -o -name '*.config.dart' -o -name '*_l10n*.dart' -o -path 'test/feature/*_test.dart' -o -name bdd_test_main.dart \) | wc -l | tr -d ' ')"
grep -c "codegen\|dart_codegen\|injectable_package\|flutter_gen_l10n" $P/BUILD.bazel | sed 's/^/- codegen words in its BUILD.bazel: /'
step "mcgen gen --check $m" "${M[@]}" gen --check $m
step "bazel build --config=lint //$P/..." tool/bazelw --output_base=$OB build --config=lint --lockfile_mode=error //$P/...
step "bazel test --nocache_test_results //$P/..." tool/bazelw --output_base=$OB test --nocache_test_results --lockfile_mode=error //$P/...
grep -E "PASSED|FAILED|Executed" /tmp/mc-verify-mod-$m.out | sed 's/^/    /'
rm -rf feature/zz_probe
echo "- removed feature/zz_probe; differences from the clean tree (tracked dirs):"
diff -rq -x .dart_tool -x build -x 'bazel-*' -x .git -x node_modules "$REF" "$T" 2>&1 | grep -v "^Only in $REF: \(documents\)$\|^Only in $REF/documents/evidence/T-0086: verifier" | head -20
echo "- end of differences"
