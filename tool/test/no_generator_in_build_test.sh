#!/bin/bash
# tool/test/no_generator_in_build_test.sh: tests for tool/checks/lib/no_generator_in_build.py (T-0091,
# ADR-0019). Synthetic trees and synthetic `bazel query` / `aquery` output; no Bazel, no network.
# The real-tree negative controls (an l10n.yaml in a feature, a declared dart_build_runner) are in
# documents/evidence/T-0091/generator-guard/.
#   tool/test/no_generator_in_build_test.sh
set -uo pipefail
REPO="$(git -C "$(dirname "${BASH_SOURCE[0]}")" rev-parse --show-toplevel)"
LIB="$REPO/tool/checks/lib/no_generator_in_build.py"
TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT
pass=0; fail=0
ok()  { echo "PASS $1"; pass=$((pass+1)); }
bad() { echo "FAIL $1${2:+: $2}"; fail=$((fail+1)); }

# l10n.yaml: a clean tree passes; an added l10n.yaml fails naming it; build outputs are ignored.
mkdir -p "$TMP/clean/feature/x/a" "$TMP/clean/feature/x/a/.dart_tool" "$TMP/clean/bazel-out/k"
echo "arb-dir: lib/l10n" > "$TMP/clean/feature/x/a/l10n.gen.yaml"
echo "x" > "$TMP/clean/feature/x/a/.dart_tool/l10n.yaml"      # tool state, not a workspace file
echo "x" > "$TMP/clean/bazel-out/k/l10n.yaml"                  # build output
out="$(python3 -I "$LIB" l10n "$TMP/clean")"; r=$?
if [[ $r -eq 0 && "$out" == *"l10n.yaml files: 0"* ]]; then ok T-0091-AC3_no_generator_clean_tree_passes
else bad T-0091-AC3_no_generator_clean_tree_passes "r=$r $out"; fi
cp "$TMP/clean/feature/x/a/l10n.gen.yaml" "$TMP/clean/feature/x/a/l10n.yaml"
out="$(python3 -I "$LIB" l10n "$TMP/clean")"; r=$?
if [[ $r -ne 0 && "$out" == *"L10N_YAML feature/x/a/l10n.yaml"* && "$out" == *"ADR-0019"* ]]; then ok T-0091-AC3_no_generator_rejects_l10n_yaml_naming_it
else bad T-0091-AC3_no_generator_rejects_l10n_yaml_naming_it "r=$r $out"; fi

# Generator targets: ordinary kinds pass; a declared generator target fails naming it, per kind.
printf 'flutter_library rule //feature/x/a:a\ndart_test rule //utility/u:u_test\n' > "$TMP/kinds-clean.txt"
out="$(python3 -I "$LIB" kinds < "$TMP/kinds-clean.txt")"; r=$?
if [[ $r -eq 0 && "$out" == *"generator targets: 0"* ]]; then ok T-0091-AC3_no_generator_ordinary_kinds_pass
else bad T-0091-AC3_no_generator_ordinary_kinds_pass "r=$r $out"; fi
for k in flutter_gen_l10n dart_build_runner_rule build_runner_entry build_runner_sdk_summary; do
  printf 'flutter_library rule //feature/x/a:a\n%s rule //feature/x/a:gen\n' "$k" > "$TMP/kinds-$k.txt"
  out="$(python3 -I "$LIB" kinds < "$TMP/kinds-$k.txt")"; r=$?
  if [[ $r -ne 0 && "$out" == *"GENERATOR_TARGET //feature/x/a:gen  ($k:"* ]]; then ok "T-0091-AC3_no_generator_rejects_${k}_target_naming_it"
  else bad "T-0091-AC3_no_generator_rejects_${k}_target_naming_it" "r=$r $out"; fi
done

# Generator actions: a summary without them passes; FlutterGenL10n or DartBuildRunner fails.
printf 'Mnemonics:\n  DartKernel: 300\n  FlutterAssets: 1\n\n' > "$TMP/aq-clean.txt"
out="$(python3 -I "$LIB" mnemonics < "$TMP/aq-clean.txt")"; r=$?
if [[ $r -eq 0 && "$out" == *"generator actions: 0"* ]]; then ok T-0091-AC3_no_generator_clean_action_graph_passes
else bad T-0091-AC3_no_generator_clean_action_graph_passes "r=$r $out"; fi
printf 'Mnemonics:\n  DartKernel: 300\n  FlutterGenL10n: 2\n  DartBuildRunner: 1\n\n' > "$TMP/aq-gen.txt"
out="$(python3 -I "$LIB" mnemonics < "$TMP/aq-gen.txt")"; r=$?
if [[ $r -ne 0 && "$out" == *"GENERATOR_ACTION FlutterGenL10n: 2"* && "$out" == *"GENERATOR_ACTION DartBuildRunner: 1"* ]]; then
  ok T-0091-AC3_no_generator_rejects_generator_actions_naming_them
else bad T-0091-AC3_no_generator_rejects_generator_actions_naming_them "r=$r $out"; fi

echo "no_generator_in_build_test: $pass passed, $fail failed"
[[ $fail -eq 0 ]]
