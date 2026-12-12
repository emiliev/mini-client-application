#!/bin/bash
# tool/test/dart_files_in_targets_test.sh: T-0097, the verdict of tool/checks/lib/dart_files_in_targets.py on
# made-up inputs (no Bazel), and that the committed allow-list has a reason on every line.
set -uo pipefail
REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
PY="$REPO/tool/checks/lib/dart_files_in_targets.py"
W="$(mktemp -d /tmp/mc-T-0097-dfit.XXXXXX)"
trap 'rm -rf "$W"' EXIT
pass=0; fail=0
check() { if [[ "$2" == 0 ]]; then echo "PASS $1"; pass=$((pass+1)); else echo "FAIL $1${3:+: $3}"; fail=$((fail+1)); fi; }

cat > "$W/allow" <<'EOF'
# comment
tool/mcgen/**              standalone package
**/test/fixtures/**        broken on purpose
spike/x/neg.dart           negative fixture
EOF
printf 'feature/a/lib/a.dart\nfeature/a/test/a_test.dart\ntool/mcgen/lib/m.dart\nutility/u/test/fixtures/bad.dart\nspike/x/neg.dart\nBUILD.bazel\n' > "$W/tracked"
printf '//feature/a:lib/a.dart\n//feature/a:test/a_test.dart\n@pub_deps//:x.dart\n' > "$W/analysed"
python3 -I -B "$PY" "$W/allow" "$W/tracked" "$W/analysed" > "$W/out1"; rc=$?
check "T-0097-S3 every file analysed or allow-listed passes" "$([[ $rc == 0 ]] && echo 0 || echo 1)" "exit $rc: $(cat "$W/out1")"
check "T-0097-S3 the summary counts analysed and allow-listed files" \
  "$(tail -1 "$W/out1" | grep -q '^5 tracked .dart files: 2 analysed by Bazel, 3 allow-listed, 0 unlisted; 0 problem(s)$' && echo 0 || echo 1)" "$(tail -1 "$W/out1")"

printf 'app/a/integration_test/j_test.dart\n' >> "$W/tracked"
python3 -I -B "$PY" "$W/allow" "$W/tracked" "$W/analysed" > "$W/out2"; rc=$?
check "T-0097-S3 a file in no target and not allow-listed fails, named" \
  "$([[ $rc == 1 ]] && grep -qx 'UNLISTED app/a/integration_test/j_test.dart' "$W/out2" && echo 0 || echo 1)" "exit $rc"

printf 'gone/**   a package that was deleted\n' >> "$W/allow"
python3 -I -B "$PY" "$W/allow" <(head -5 "$W/tracked") "$W/analysed" > "$W/out3"; rc=$?
check "T-0097-S3 an allow-list entry that matches nothing fails as stale" \
  "$([[ $rc == 1 ]] && grep -qx 'STALE gone/\*\*' "$W/out3" && echo 0 || echo 1)" "exit $rc"

printf 'feature/**/lib/*.dart\n' > "$W/allow2"
python3 -I -B "$PY" "$W/allow2" <(printf 'feature/a/lib/a.dart\n') "$W/analysed" > "$W/out4"; rc=$?
check "T-0097-S3 an entry without a reason fails" "$([[ $rc == 1 ]] && grep -qx 'NOREASON feature/\*\*/lib/\*.dart' "$W/out4" && echo 0 || echo 1)" "exit $rc"
check "T-0097-S3 an entry that hides an analysed file fails" \
  "$(grep -qx 'ANALYSED feature/\*\*/lib/\*.dart feature/a/lib/a.dart' "$W/out4" && echo 0 || echo 1)"

printf '//app/a:integration_test/j_test.dart\n' > "$W/viatest"
python3 -I -B "$PY" <(grep -v "^gone" "$W/allow") "$W/tracked" "$W/analysed" "$W/viatest" > "$W/out2b"; rc=$?
check "T-0097-S3 a file reached only through a dart_analysis_test counts as analysed and says which commands check it" \
  "$([[ $rc == 0 ]] && grep -qx 'COVERED app/a/integration_test/j_test.dart lint build, test gate (dart_analysis_test), tool/analyze.sh (names the manual target)' "$W/out2b" && tail -1 "$W/out2b" | grep -q '1 only through a dart_analysis_test' && echo 0 || echo 1)" "exit $rc: $(cat "$W/out2b")"

r="$(python3 -I -B -c "
import sys; sys.path.insert(0, '$REPO/tool/checks/lib')
import dart_files_in_targets as d
rx = d.glob_re('**/test/fixtures/**')
print(bool(rx.match('a/b/test/fixtures/x/y.dart')), bool(rx.match('test/fixtures/y.dart')), bool(rx.match('a/test/fixturesx/y.dart')))
rx = d.glob_re('tool/*/x.dart')
print(bool(rx.match('tool/a/x.dart')), bool(rx.match('tool/a/b/x.dart')))
print(d.label_path('//:a.dart'), d.label_path('//p/q:lib/x.dart'), d.label_path('@r//:x.dart'))
")"
check "T-0097-S3 globs: ** spans directories, * stays in one; labels map to paths" \
  "$([[ "$r" == $'True True False\nTrue False\na.dart p/q/lib/x.dart None' ]] && echo 0 || echo 1)" "$r"

r="$(python3 -I -B -c "
import sys; sys.path.insert(0, '$REPO/tool/checks/lib')
import dart_files_in_targets as d
a = d.parse_allowlist(open('$REPO/tool/checks/T-0097-S3_dart_files_allowlist.txt').read())
print(len(a), sum(1 for g, r in a if not r))
")"
check "T-0097-S3 the committed allow-list gives a reason for every entry" "$([[ "${r#* }" == 0 && "${r% *}" -gt 0 ]] && echo 0 || echo 1)" "$r"

# T-0097 step 3: a part listed by other targets than its library.
R="$W/tree"; mkdir -p "$R/feature/a/lib"
printf "part 'a_part.dart';\n" > "$R/feature/a/lib/a.dart"; printf "part of 'a.dart';\n" > "$R/feature/a/lib/a_part.dart"
printf "part 'b_part.dart';\n" > "$R/feature/a/lib/b.dart"; printf "part of 'b.dart';\n" > "$R/feature/a/lib/b_part.dart"
printf 'feature/a/lib/a.dart\nfeature/a/lib/a_part.dart\nfeature/a/lib/b.dart\nfeature/a/lib/b_part.dart\n' > "$W/tracked5"
printf '//feature/a:lib/a.dart\n//feature/a:lib/a_part.dart\n//feature/a:lib/b.dart\n//feature/a:lib/b_part.dart\n' > "$W/analysed5"
cat > "$W/rules-ok" <<'EOF'
# /abs/feature/a/BUILD.bazel:3:13
dart_library(
  name = "a",
  srcs = ["//feature/a:lib/a.dart", "//feature/a:lib/a_part.dart"],
)
# /abs/feature/a/BUILD.bazel:9:13
dart_library(
  name = "b",
  srcs = [
    "//feature/a:lib/b.dart",
    "//feature/a:lib/b_part.dart",
  ],
  deps = [":a"],
)
EOF
: > "$W/allow5"
python3 -I -B "$PY" "$W/allow5" "$W/tracked5" "$W/analysed5" /dev/null "$W/rules-ok" "$R" > "$W/out5"; rc=$?
check "T-0097-S3 parts listed with their libraries pass" "$([[ $rc == 0 ]] && grep -q '^2 part directive(s) checked across targets; 0 listed apart' "$W/out5" && echo 0 || echo 1)" "exit $rc: $(cat "$W/out5")"
sed 's#"//feature/a:lib/a_part.dart"\]#"//feature/a:lib/a_part.dart", "//feature/a:lib/b_part.dart"]#; s#^    "//feature/a:lib/b_part.dart",##' "$W/rules-ok" > "$W/rules-bad"
python3 -I -B "$PY" "$W/allow5" "$W/tracked5" "$W/analysed5" /dev/null "$W/rules-bad" "$R" > "$W/out6"; rc=$?
check "T-0097-S3 a part listed in another target than its library fails, named" \
  "$([[ $rc == 1 ]] && grep -qx 'CROSSPART feature/a/lib/b.dart feature/a/lib/b_part.dart' "$W/out6" && echo 0 || echo 1)" "exit $rc: $(cat "$W/out6")"

echo; echo "dart_files_in_targets_test: $pass passed, $fail failed"
[[ $fail == 0 ]]
