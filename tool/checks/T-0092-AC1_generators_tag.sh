#!/bin/bash
# T-0092-AC1: the tests that run a code generator carry the `generators` tag, and the tag is
# exactly the set a clean machine cannot run. With an EMPTY pub cache for the overlay resolution
# (the CI runner's state: the generator packages are not in the pub cache):
#   1. the untagged tool/mcgen suite passes (this is what CI gate 6 runs);
#   2. every tagged test fails there (and at least 5 exist), so none is tagged without need.
# The mcgen and loc packages are resolved first with the real cache (CI resolves them online);
# only the overlay's `pub get --offline` meets the empty cache. MC_DART overrides `fvm dart`.
#   tool/checks/T-0092-AC1_generators_tag.sh [--out FILE]
set -uo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"
cd "$REPO"
read -r -a DART <<< "${MC_DART:-fvm dart}"
rc=0
empty="$(mktemp -d)"
overlay="tool/build_runner_overlay/.dart_tool"
aside=""
if [[ -e "$overlay" ]]; then
  aside="$(mktemp -d)"
  mv "$overlay" "$aside/.dart_tool"
fi
json="$(mktemp)"
log="$(mktemp)"
cleanup() {
  rm -rf "$empty" "$overlay" "$json" "$log"
  if [[ -n "$aside" ]]; then
    mv "$aside/.dart_tool" "$overlay"
    rm -rf "$aside"
  fi
}
trap cleanup EXIT
report "# T-0092-AC1: the generators tag" "" "HEAD \`$(git rev-parse --short HEAD)\`" ""
for d in tool/loc tool/mcgen; do
  (cd "$d" && "${DART[@]}" pub get >/dev/null 2>&1) || { report "- **FAIL**: pub get in $d"; rc=1; }
done
if (cd tool/mcgen && PUB_CACHE="$empty" "${DART[@]}" test --exclude-tags generators --reporter=expanded > "$log" 2>&1); then
  report "- PASS: the untagged suite passes with an empty pub cache: $(grep -aE 'All tests passed' "$log" | tail -1)"
else
  report "- **FAIL**: the untagged suite fails with an empty pub cache" '```' "$(tail -20 "$log")" '```'
  rc=1
fi
(cd tool/mcgen && PUB_CACHE="$empty" "${DART[@]}" test -t generators --run-skipped --reporter json > "$json" 2>&1)
# the JSON stream also holds the hidden "loading <file>" entries: count only the real tests
read -r ran ok < <(python3 -I -c '
import json, sys
done = [e for e in map(json.loads, open(sys.argv[1])) if e.get("type") == "testDone" and not e.get("hidden")]
print(len(done), sum(1 for e in done if e["result"] == "success" and not e.get("skipped")))
' "$json")
if [[ $ran -ge 5 && $ok -eq 0 ]]; then
  report "- PASS: all $ran tagged tests fail with an empty pub cache (none passes)"
else
  report "- **FAIL**: tagged tests run=$ran, passing with an empty cache=$ok (want run>=5, passing=0)"
  rc=1
fi
finish T-0092-AC1 "$rc"
