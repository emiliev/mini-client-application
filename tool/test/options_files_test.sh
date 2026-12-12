#!/bin/bash
# tool/test/options_files_test.sh: T-0097, tool/checks/lib/options_files.py on made-up trees (no Bazel), and the
# committed tree passing tool/checks/T-0097-S3_options_files.sh.
set -uo pipefail
REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
PY="$REPO/tool/checks/lib/options_files.py"
W="$(mktemp -d /tmp/mc-T-0097-opts.XXXXXX)"
trap 'rm -rf "$W"' EXIT
pass=0; fail=0
check() { if [[ "$2" == 0 ]]; then echo "PASS $1"; pass=$((pass+1)); else echo "FAIL $1${3:+: $3}"; fail=$((fail+1)); fi; }
put() { mkdir -p "$(dirname "$W/$1")"; printf '%b' "$2" > "$W/$1"; echo "$1" >> "$W/list"; }

put analysis_options.yaml 'include: package:mc_analysis/analysis_options.yaml\n\nanalyzer:\n  exclude:\n    - "**/test/fixtures/**"\n'
put utility/a/analysis_options.yaml '# shared\ninclude: package:mc_analysis/analysis_options.yaml\n'
put utility/b/analysis_options.yaml 'include: package:mc_analysis/analysis_options.yaml\nanalyzer:\n  exclude:\n    - "test/fixtures/**"\n'
put tool/gen/analysis_options.yaml 'analyzer:\n  language:\n    strict-casts: true\n'
put third_party/x/analysis_options.yaml 'analyzer:\n  exclude:\n    - build/**\n'
python3 -I -B "$PY" "$W" "$W/list" > "$W/out1"; rc=$?
check "T-0097-S3 options: only the shared include and covered excludes pass; tool packages and vendored code are exempt" \
  "$([[ $rc == 0 ]] && tail -1 "$W/out1" | grep -q '^2 package-level options file(s) checked, 2 exempt; 0 line' && echo 0 || echo 1)" "exit $rc: $(cat "$W/out1")"

put feature/c/analysis_options.yaml 'include: package:mc_analysis/analysis_options.yaml\nlinter:\n  rules:\n    - avoid_print # mine\n'
put utility/d/analysis_options.yaml 'analyzer:\n  exclude:\n    - build/**\n  errors:\n    todo: error\n'
python3 -I -B "$PY" "$W" "$W/list" > "$W/out2"; rc=$?
check "T-0097-S3 options: a lint rule a package enables for itself fails, named" \
  "$([[ $rc == 1 ]] && grep -qx 'EXTRA feature/c/analysis_options.yaml: linter:' "$W/out2" && grep -qx 'EXTRA feature/c/analysis_options.yaml: - avoid_print' "$W/out2" && echo 0 || echo 1)" "$(cat "$W/out2")"
check "T-0097-S3 options: an exclude the root does not cover and an errors: section fail" \
  "$(grep -qx 'EXTRA utility/d/analysis_options.yaml: - build/\*\*' "$W/out2" && grep -qx 'EXTRA utility/d/analysis_options.yaml: errors:' "$W/out2" && echo 0 || echo 1)" "$(cat "$W/out2")"

put utility/e/analysis_options.yaml ''
put utility/f/analysis_options.yaml 'analyzer:\n  exclude:\n    - "test/fixtures/**"\n'
python3 -I -B "$PY" "$W" "$W/list" > "$W/out3"; rc=$?
check "T-0097-S3 options: a file without the shared include fails, empty or with only a covered exclude" \
  "$([[ $rc == 1 ]] && grep -q '^NOINCLUDE utility/e/analysis_options.yaml' "$W/out3" && grep -q '^NOINCLUDE utility/f/analysis_options.yaml' "$W/out3" && ! grep -q '^NOINCLUDE utility/a/' "$W/out3" && echo 0 || echo 1)" "$(cat "$W/out3")"

"$REPO/tool/checks/T-0097-S3_options_files.sh" > "$W/repo.out" 2>&1; rc=$?
check "T-0097-S3 options: the committed tree passes" "$([[ $rc == 0 ]] && echo 0 || echo 1)" "$(cat "$W/repo.out")"

echo; echo "options_files_test: $pass passed, $fail failed"
[[ $fail == 0 ]]
