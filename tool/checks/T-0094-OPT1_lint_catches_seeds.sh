#!/bin/bash
# T-0094 OPT 1: with the analysis aspect off `bazel test`, the lint gate still catches an
# analyzer error and a format error in a library and in a test file.
#
#   tool/checks/T-0094-OPT1_lint_catches_seeds.sh [--out FILE]
#
# On a private clone of HEAD (never the checkout), with its own output base:
#   0. `build --config=lint` of the package is clean;
#   1-4. each seed alone makes it fail: an `always_declare_return_types` violation (compiles, so
#        only the analyzer sees it) and a mis-formatted declaration, each in lib/ and in test/;
#   5. `test` of the package with the analyzer seed in its test file passes: tests no longer
#      analyse (the behaviour OPT 1 changes on purpose).
# The clone and the output base are removed and the server shut down, whatever happens.
# T-0097 step 2: `--config=lint` now builds the two checks only (no kernels); the seeds here are
# analyzer and format seeds, so every row means what it did. tool/checks/T-0097-S2_lint_configs.sh
# covers `lint_all` and `test --config=lint`.
set -uo pipefail
REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
OUT=""
[[ "${1:-}" == "--out" ]] && OUT="${2:?--out needs a file}"
PKG=utility/mc_formatters
LIB="$PKG/lib/src/money.dart"
TST="$PKG/test/formatters_test.dart"
WORK="$(mktemp -d /tmp/mc-T-0094-lintseed.XXXXXX)"
CLONE="$WORK/src"
OB="$WORK/ob"
cleanup() {
  [[ -x "$CLONE/tool/bazelw" ]] && (cd "$CLONE" && tool/bazelw --output_base="$OB" shutdown >/dev/null 2>&1)
  chmod -R u+w "$WORK" 2>/dev/null
  rm -rf "$WORK"
}
trap cleanup EXIT
git clone -q --no-hardlinks --no-checkout "$REPO" "$CLONE" && git -C "$CLONE" checkout -q --detach "$(git -C "$REPO" rev-parse HEAD)" || exit 1
commit="$(git -C "$CLONE" rev-parse --short HEAD)"
bz() { (cd "$CLONE" && tool/bazelw --output_base="$OB" "$@" >"$WORK/last.log" 2>&1); }
lint() { bz build --lockfile_mode=error --config=lint "//$PKG/..."; }
restore() { git -C "$CLONE" checkout -q -- "$LIB" "$TST"; }

rows=()
fail=0
row() {  # row <name> <want: pass|fail> <exit code>
  local got=pass
  [[ $3 -ne 0 ]] && got=fail
  local verdict=PASS
  [[ $got != "$2" ]] && { verdict=FAIL; fail=1; }
  rows+=("| $1 | expected $2 | exit $3 | $verdict |")
}

lint; row "0. lint, no seed" pass $?
printf '\nmcPerfSeed() => 1;\n' >> "$CLONE/$LIB"; lint; row "1. lint, analyzer seed in lib/" fail $?; restore
printf '\nint  mcPerfSeed( )=>1 ;\n' >> "$CLONE/$LIB"; lint; row "2. lint, format seed in lib/" fail $?; restore
printf '\nmcPerfSeed() => 1;\n' >> "$CLONE/$TST"; lint; row "3. lint, analyzer seed in test/" fail $?; restore
printf '\nint  mcPerfSeed( )=>1 ;\n' >> "$CLONE/$TST"; lint; row "4. lint, format seed in test/" fail $?; restore
printf '\nmcPerfSeed() => 1;\n' >> "$CLONE/$TST"; bz test --lockfile_mode=error "//$PKG/..."
row "5. test (no analysis), analyzer seed in test/" pass $?; restore

report=("# T-0094 OPT 1: the lint gate still catches seeded errors" ""
  "Clone of HEAD \`$commit\`, package \`//$PKG/...\`, own output base; seeds: \`mcPerfSeed() => 1;\` (always_declare_return_types) and \`int  mcPerfSeed( )=>1 ;\` (format)." ""
  "| step | want | got | verdict |" "|---|---|---|---|" "${rows[@]}" ""
  "RESULT: $([[ $fail == 0 ]] && echo PASS || echo FAIL)")
printf '%s\n' "${report[@]}"
[[ -n "$OUT" ]] && printf '%s\n' "${report[@]}" > "$OUT"
exit $fail
