#!/bin/bash
# tool/analyze.sh: the analysis a developer runs instead of `flutter analyze` (T-0097, F-0100).
#
#   tool/analyze.sh                 the analysis and format checks of every target the change since the merge
#                                   base with origin/main can affect (working tree included), as CI gate 3
#   tool/analyze.sh --all           every target (//...)
#   tool/analyze.sh PATTERN...      these target patterns (e.g. //utility/mc_prelude/...)
#   tool/analyze.sh --base REF      the merge base with REF instead of origin/main
#   tool/analyze.sh --stock         `fvm flutter analyze` at the root, for comparison (the root options file
#                                   excludes the bazel-* links and documents/)
#   tool/analyze.sh ... -- ARGS     ARGS go to Bazel (e.g. `-- --config=budget16`)
#
# Runs `tool/bazelw build --config=analyze --keep_going`: the checks only, no kernels. That config builds no
# test runfiles, so a `dart_analysis_test` checks nothing under it: the `manual` targets such tests name (the e2e
# journeys, `e2e_sources`) are added to the patterns whenever their test is selected. Prints one line per
# diagnostic, `path:line:col  severity  rule  message`, sorted and de-duplicated (a file two targets list is
# reported once), one line per file the format check would change, and a summary line. Exit 0 when there is
# nothing, 1 on any diagnostic (infos included, as `flutter analyze` and CI gate 3). When Bazel also failed for
# another reason (a loading or build error), its ERROR lines are printed, the analysis is said to be incomplete
# and the log is kept; with no diagnostic the exit code is Bazel's.
# What Bazel does not see (files in no target; see tool/checks/T-0097-S3_dart_files_in_targets.sh) is not checked.
#
# MC_BAZEL_STARTUP: Bazel startup options (split on spaces, e.g. an own --output_base), as tool/ci/ci.sh.
# MC_FLUTTER: the flutter command for --stock (default `fvm flutter`).
set -uo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
all=0
stock=0
base="origin/main"
patterns=()
extra=()
while [[ $# -gt 0 ]]; do
  case "$1" in
    --all) all=1; shift ;;
    --stock) stock=1; shift ;;
    --base) base="${2:?--base needs a git ref}"; shift 2 ;;
    --) shift; extra=("$@"); break ;;
    -h|--help) sed -n '2,24p' "$0" | sed 's/^# \{0,1\}//'; exit 0 ;;
    //*|@*) patterns+=("$1"); shift ;;
    *) echo "tool/analyze.sh: unknown argument $1 (see --help)" >&2; exit 2 ;;
  esac
done

if [[ $stock == 1 ]]; then
  read -r -a flutter <<< "${MC_FLUTTER:-fvm flutter}"
  cd "$ROOT" && exec "${flutter[@]}" analyze --no-pub ${extra[@]+"${extra[@]}"}
fi

read -r -a startup <<< "${MC_BAZEL_STARTUP:-}"
bz() { "$ROOT/tool/bazelw" ${startup[@]+"${startup[@]}"} "$@"; }
sel=()
if [[ ${#patterns[@]} -gt 0 ]]; then
  sel=("${patterns[@]}")
  what="${#patterns[@]} pattern(s)"
elif [[ $all == 1 ]]; then
  sel=(//...)
  what="every target"
else
  out="$("$ROOT/tool/ci/affected_tests.sh" "$base" --kind all)" || { echo "tool/analyze.sh: the selector failed" >&2; exit 2; }
  if [[ -z "$out" ]]; then
    echo "No target is affected by the change since the merge base with $base: nothing to analyze."
    exit 0
  elif [[ "$out" == "//..." ]]; then
    sel=(//...)
    what="every target (the change can affect the build graph)"
  else
    while IFS= read -r t; do sel+=("$t"); done <<< "$out"
    what="${#sel[@]} affected target(s)"
  fi
fi

work="$(mktemp -d "${TMPDIR:-/tmp}/mc-analyze.XXXXXX")"
trap '[[ -e "$work/keep" ]] || rm -rf "$work"' EXIT
printf '%s\n' "${sel[@]}" > "$work/targets.txt"
# The manual targets the selected dart_analysis_tests check (they are analysed only through the test's runfiles,
# which --config=analyze does not build).
expr="labels(targets, kind(\"dart_analysis_test rule\", $(printf '%s + ' "${sel[@]}" | sed 's/ + $//')))"
if ! bz query --noshow_progress --lockfile_mode=error --output=label "$expr" > "$work/manual.txt" 2> "$work/query.log"; then
  : > "$work/keep"
  echo "tool/analyze.sh: the query for dart_analysis_test targets failed; see $work/query.log" >&2
  exit 2
fi
grep '^//' "$work/manual.txt" >> "$work/targets.txt"
n_manual="$(grep -c '^//' "$work/manual.txt")"
[[ "$n_manual" -gt 0 ]] && what="$what and $n_manual target(s) a dart_analysis_test checks"
echo "Analyzing $what ..." >&2
bz build --config=analyze --keep_going --color=no --curses=no ${extra[@]+"${extra[@]}"} \
  "--target_pattern_file=$work/targets.txt" > "$work/bazel.log" 2>&1
rc=$?
python3 -I -B - "$work/bazel.log" "$rc" "$what" "$work/keep" <<'PY'
import re, sys
log, rc, what, keep = sys.argv[1], int(sys.argv[2]), sys.argv[3], sys.argv[4]
diag = re.compile(r"^\s*(error|warning|info) - (\S+?):(\d+):(\d+) - (.*) - ([a-z0-9_]+)\s*$")
changed = re.compile(r"^Changed (\S+)")
# The ERROR lines a check's own failure prints; anything else means something was not analysed.
check_failed = re.compile(r"^ERROR: .*: (Analyzing Dart sources of|Checking Dart formatting of) .* failed")
generic = re.compile(r"^ERROR: Build did NOT complete successfully")
seen, rows, fmt, other = set(), [], set(), []
for ln in open(log, errors="replace"):
    ln = ln.rstrip("\n")
    m = diag.match(ln)
    if m:
        sev, path, line, col, msg, code = m.groups()
        key = (path, int(line), int(col), code)
        if key not in seen:
            seen.add(key)
            rows.append((path, int(line), int(col), sev, code, msg))
        continue
    m = changed.match(ln)
    if m:
        p = m.group(1)
        # A staged copy (bazel-out/…/<target>.format/src/<workspace path>): keep the workspace path. A path
        # the check already prints workspace-relative is left alone.
        if p.startswith("bazel-out/") and ".format/src/" in p:
            p = p.split(".format/src/", 1)[1]
        fmt.add(p)
        continue
    if ln.startswith("ERROR:") and not check_failed.match(ln) and not generic.match(ln):
        other.append(ln)
for path, line, col, sev, code, msg in sorted(rows):
    print("%s:%d:%d  %s  %s  %s" % (path, line, col, sev, code, msg))
for p in sorted(fmt):
    print("%s  format  dart format would change this file" % p)
counts = {s: sum(1 for r in rows if r[3] == s) for s in ("error", "warning", "info")}
n = len(rows) + len(fmt)
incomplete = rc != 0 and (other or not n)
if incomplete:
    open(keep, "w").close()
    for e in other[-15:]:
        print(e)
if n:
    print("%d issue(s) in %s: %d error(s), %d warning(s), %d info(s), %d file(s) to format." % (
        n, what, counts["error"], counts["warning"], counts["info"], len(fmt)))
if incomplete:
    print("The analysis is incomplete: Bazel failed for another reason as well (exit %d; the ERROR lines above); "
          "the full log is %s." % (rc, log) if n else
          "The build failed without a diagnostic (exit %d); the full log is %s." % (rc, log))
    sys.exit(1 if n else rc)
if n:
    sys.exit(1)
print("No issues found in %s." % what)
sys.exit(0)
PY
