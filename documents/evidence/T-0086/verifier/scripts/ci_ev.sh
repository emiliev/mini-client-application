#!/bin/bash
C=/tmp/mc-verify-T-0086-ci
echo "tool/ci/ci.sh (MC_BAZEL_STARTUP=--output_base=/tmp/mc-ob-T-0086-verifier-branch), gate table without the seconds column:"
grep -E "^\| " $C/ci.out | awk -F'|' '{print "|"$2"|"$3"|"$4"|"}'
grep "ci exit" $C/ci.out
echo
echo "Generator work dirs (.dart_tool/mc_gen) mtimes, newest three, before and after ci.sh (identical = tool/gen.sh never ran):"
cat $C/before.txt; echo "--"; cat $C/after.txt
echo
echo "Gate logs naming tool/gen.sh, build_runner, gen-l10n or a codegen mnemonic:"
grep -lE "tool/gen.sh|build_runner|gen-l10n|DartCodegen|FlutterGenL10n" $C/gate-*.log || echo "  none"
