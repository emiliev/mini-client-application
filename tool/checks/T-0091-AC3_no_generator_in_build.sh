#!/bin/bash
# T-0091-AC3 (ADR-0019): no code generator comes back into the Bazel build. Fails, naming the file or
# target, on:
#   1. any l10n.yaml in the tree (rules_flutter >= 0.31 runs gen-l10n inside Bazel for a member that
#      has one, with no opt-out, and drops the committed copies from srcs; options live in
#      l10n.gen.yaml). Exceptions: none (L10N_EXCEPTIONS in the library);
#   2. any target of a generator rule kind in //... (`bazel query --output=label_kind`): flutter_gen_l10n
#      (the implicit `_gen_l10n`), dart_build_runner_rule and the build_runner support rules;
#   3. any generator action (FlutterGenL10n, DartBuildRunner*) in the app's configured graph
#      (`aquery --config=sim deps(//app/mini_client:mini_client_ios) --output=summary`). It analyses
#      only what the sim app build (CI gate 10) analyses, so on a warm server it runs no new actions.
# The kinds and mnemonics come from the pinned rules' source; the verdicts are in
# tool/checks/lib/no_generator_in_build.py (tests: tool/test/no_generator_in_build_test.sh).
# Runs no generator: a CI gate and a TL merge gate.
#   MC_BAZEL_STARTUP=--output_base=... tool/checks/T-0091-AC3_no_generator_in_build.sh [--out FILE]
set -uo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"
cd "$REPO"
LIB="$REPO/tool/checks/lib/no_generator_in_build.py"
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
rc=0
report "# T-0091-AC3: no code generator in the Bazel build (ADR-0019)" ""
probe() {  # probe <title> <python subcommand...> (stdin: the probe's input)
  local title="$1"; shift
  python3 -I "$LIB" "$@" > "$tmp/out" 2>&1 || rc=1
  report "## $title" "" "- $(tail -1 "$tmp/out")"
  grep -E '^(L10N_YAML|GENERATOR_TARGET|GENERATOR_ACTION) ' "$tmp/out" | sed 's/^/  - /' | while IFS= read -r l; do report "$l"; done
  report ""
}
query_or_fail() {  # query_or_fail <title> <out> <bazel args...>
  local title="$1" out="$2"; shift 2
  if ! bzw "$@" > "$out" 2> "$tmp/err"; then
    report "## $title" "" "The Bazel command failed; its stderr:" '```' "$(cat "$tmp/err")" '```' ""
    rc=1; return 1
  fi
}
probe "l10n.yaml files" l10n "$REPO" < /dev/null
kinds="$(IFS='|'; python3 -I -c "import sys; sys.path.insert(0, '$REPO/tool/checks/lib'); import no_generator_in_build as g; print('|'.join(g.GENERATOR_KINDS))")"
if query_or_fail "Generator targets" "$tmp/kinds" query --noshow_progress --output=label_kind "kind(\"^($kinds) rule\$\", //...)"; then
  probe "Generator targets in //..." kinds < "$tmp/kinds"
fi
if query_or_fail "Generator actions" "$tmp/aq" aquery --noshow_progress --config=sim --output=summary 'deps(//app/mini_client:mini_client_ios)'; then
  probe "Generator actions in the app's graph" mnemonics < "$tmp/aq"
fi
finish T-0091-AC3_no_generator_in_build "$rc"
