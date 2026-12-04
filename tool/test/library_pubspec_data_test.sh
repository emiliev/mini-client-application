#!/bin/bash
# tool/test/library_pubspec_data_test.sh: tests for tool/checks/lib/library_pubspec_data.py (T-0091).
# Synthetic `bazel query --output=build` text and a fake repo tree; no Bazel, no network.
#   tool/test/library_pubspec_data_test.sh
set -uo pipefail
REPO="$(git -C "$(dirname "${BASH_SOURCE[0]}")" rev-parse --show-toplevel)"
LIB="$REPO/tool/checks/lib/library_pubspec_data.py"
TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT
pass=0; fail=0
ok()  { echo "PASS $1"; pass=$((pass+1)); }
bad() { echo "FAIL $1${2:+: $2}"; fail=$((fail+1)); }

# Fake repo: three packages with a pubspec, one without.
for p in utility/a utility/b feature/x/c; do mkdir -p "$TMP/$p" && echo "name: ${p##*/}" > "$TMP/$p/pubspec.yaml"; done
mkdir -p "$TMP/spike/nopub"

rule() {  # rule <pkg> <name> <data labels...>
  local pkg="$1" name="$2"; shift 2
  local data="" l
  for l in "$@"; do data="$data${data:+, }\"$l\""; done
  printf '# %s/BUILD.bazel:1:1\nflutter_library(\n  name = "%s",\n  generator_name = "%s",\n  generator_function = "flutter_library",\n  generator_location = "%s/BUILD.bazel:1:16",\n  srcs = ["//%s:lib/%s.dart"],\n' \
    "$pkg" "$name" "$name" "$pkg" "$pkg" "$name"
  [[ -n "$data" ]] && printf '  data = [%s],\n' "$data"
  printf '  package_name = "%s",\n)\n# Rule %s instantiated at (most recent call last):\n\n' "$name" "$name"
}
run() { python3 -I "$LIB" "$TMP" < "$1"; }

# All good: own pubspec (alone, and among other data); a package without a pubspec is skipped.
{ rule utility/a a "//utility/a:pubspec.yaml"
  rule utility/b b "//utility/b:assets/x.png" "//utility/b:pubspec.yaml"
  rule spike/nopub nopub; } > "$TMP/good.txt"
out="$(run "$TMP/good.txt")"; r=$?
if [[ $r -eq 0 && "$out" == *"checked 2 flutter_library"* && "$out" != *nopub* ]]; then ok T-0091-AC3_pubspec_check_accepts_own_pubspec
else bad T-0091-AC3_pubspec_check_accepts_own_pubspec "r=$r $out"; fi

# Negative control 1: a library that lists ANOTHER package's pubspec fails, naming the target.
{ rule utility/a a "//utility/a:pubspec.yaml"
  rule feature/x/c c "//utility/a:pubspec.yaml"; } > "$TMP/other.txt"
out="$(run "$TMP/other.txt")"; r=$?
if [[ $r -ne 0 && "$out" == *"WRONG    //feature/x/c:c"* && "$out" == *"//utility/a:pubspec.yaml, not its own //feature/x/c:pubspec.yaml"* ]]; then
  ok T-0091-AC3_pubspec_check_rejects_another_packages_pubspec
else bad T-0091-AC3_pubspec_check_rejects_another_packages_pubspec "r=$r $out"; fi

# Negative control 2: a library that lists none fails, naming the target.
{ rule utility/a a "//utility/a:pubspec.yaml"
  rule utility/b b "//utility/b:assets/x.png"; } > "$TMP/none.txt"
out="$(run "$TMP/none.txt")"; r=$?
if [[ $r -ne 0 && "$out" == *"MISSING  //utility/b:b"* ]]; then ok T-0091-AC3_pubspec_check_rejects_missing_pubspec
else bad T-0091-AC3_pubspec_check_rejects_missing_pubspec "r=$r $out"; fi

# A library with no data attribute at all is MISSING too.
{ rule utility/b b; } > "$TMP/nodata.txt"
out="$(run "$TMP/nodata.txt")"; r=$?
if [[ $r -ne 0 && "$out" == *"MISSING  //utility/b:b"* ]]; then ok T-0091-AC3_pubspec_check_rejects_no_data_attribute
else bad T-0091-AC3_pubspec_check_rejects_no_data_attribute "r=$r $out"; fi

# Nothing checked (an empty or failed query) is a failure, not a pass.
: > "$TMP/empty.txt"
out="$(run "$TMP/empty.txt")"; r=$?
if [[ $r -ne 0 && "$out" == *"checked 0"* ]]; then ok T-0091-AC3_pubspec_check_fails_when_nothing_checked
else bad T-0091-AC3_pubspec_check_fails_when_nothing_checked "r=$r $out"; fi

echo "library_pubspec_data_test: $pass passed, $fail failed"
[[ $fail -eq 0 ]]
