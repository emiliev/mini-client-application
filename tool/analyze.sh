#!/bin/bash
# tool/analyze.sh: the analysis a developer runs instead of `flutter analyze` (T-0097, F-0100).
#
#   tool/analyze.sh                 the analysis and format checks of every target the change since the merge
#                                   base with origin/main can affect (working tree included), as CI gate 3
#   tool/analyze.sh --all           every target (//...)
#   tool/analyze.sh --base REF      the merge base with REF instead of origin/main
#   tool/analyze.sh --stock         `fvm flutter analyze` at the root, for comparison (the root options file
#                                   excludes the bazel-* links and documents/)
#   tool/analyze.sh ... -- ARGS     ARGS go to Bazel (e.g. `-- --config=budget16`)
#
# Runs `tool/bazelw build --config=lint --keep_going`: the checks only, no kernels (T-0097 step 2). Prints one
# line per diagnostic, `path:line:col  severity  rule  message`, sorted and de-duplicated (a file two targets
# list is reported once), one line per file the format check would change, and a summary line. Exit 0 when
# there is nothing, 1 on any diagnostic (infos included, as `flutter analyze` and CI gate 3), Bazel's exit
# code when the build failed for another reason (its ERROR lines are printed, the full log is kept).
# What Bazel does not see (files in no target; see tool/checks/T-0097-S3_dart_files_in_targets.sh) is not checked.
#
# MC_BAZEL_STARTUP: Bazel startup options (split on spaces, e.g. an own --output_base), as tool/ci/ci.sh.
# MC_FLUTTER: the flutter command for --stock (default `fvm flutter`).
set -uo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
all=0
stock=0
base="origin/main"
extra=()
while [[ $# -gt 0 ]]; do
  case "$1" in
    --all) all=1; shift ;;
    --stock) stock=1; shift ;;
    --base) base="${2:?--base needs a git ref}"; shift 2 ;;
    --) shift; extra=("$@"); break ;;
    -h|--help) sed -n '2,20p' "$0" | sed 's/^# \{0,1\}//'; exit 0 ;;
    *) echo "tool/analyze.sh: unknown argument $1 (see --help)" >&2; exit 2 ;;
  esac
done

if [[ $stock == 1 ]]; then
  read -r -a flutter <<< "${MC_FLUTTER:-fvm flutter}"
  cd "$ROOT" && exec "${flutter[@]}" analyze --no-pub ${extra[@]+"${extra[@]}"}
fi

read -r -a startup <<< "${MC_BAZEL_STARTUP:-}"
work="$(mktemp -d "${TMPDIR:-/tmp}/mc-analyze.XXXXXX")"
targets=()
if [[ $all == 1 ]]; then
  targets=(//...)
  what="every target"
else
  sel="$("$ROOT/tool/ci/affected_tests.sh" "$base" --kind all)" || { echo "tool/analyze.sh: the selector failed" >&2; exit 2; }
  if [[ -z "$sel" ]]; then
    echo "No target is affected by the change since the merge base with $base: nothing to analyze."
    rm -rf "$work"
    exit 0
  elif [[ "$sel" == "//..." ]]; then
    targets=(//...)
    what="every target (the change can affect the build graph)"
  else
    printf '%s\n' "$sel" > "$work/targets.txt"
    targets=("--target_pattern_file=$work/targets.txt")
    what="$(wc -l < "$work/targets.txt" | tr -d ' ') affected target(s)"
  fi
fi
echo "Analyzing $what ..." >&2
"$ROOT/tool/bazelw" ${startup[@]+"${startup[@]}"} build --config=lint --keep_going --color=no --curses=no \
  ${extra[@]+"${extra[@]}"} "${targets[@]}" > "$work/bazel.log" 2>&1
rc=$?
python3 -I - "$work/bazel.log" "$rc" "$what" <<'PY'
import re, sys
log, rc, what = sys.argv[1], int(sys.argv[2]), sys.argv[3]
diag = re.compile(r"^\s*(error|warning|info) - (\S+?):(\d+):(\d+) - (.*) - ([a-z0-9_]+)\s*$")
changed = re.compile(r"^Changed (\S+)")
tops = ("app/", "feature/", "utility/", "tool/", "spike/", "third_party/", "domain/")
seen, rows, fmt = set(), [], set()
errors = []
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
        if "/src/" in p:  # a staged copy: the rules stage workspace files under <project>/src/
            p = p.rsplit("/src/", 1)[1]
        elif not p.startswith(tops):
            for t in tops:
                i = p.rfind("/" + t)
                if i >= 0:
                    p = p[i + 1:]
                    break
        fmt.add(p)
        continue
    if ln.startswith("ERROR:"):
        errors.append(ln)
for path, line, col, sev, code, msg in sorted(rows):
    print("%s:%d:%d  %s  %s  %s" % (path, line, col, sev, code, msg))
for p in sorted(fmt):
    print("%s  format  dart format would change this file" % p)
counts = {s: sum(1 for r in rows if r[3] == s) for s in ("error", "warning", "info")}
n = len(rows) + len(fmt)
if n:
    print("%d issue(s) in %s: %d error(s), %d warning(s), %d info(s), %d file(s) to format." % (
        n, what, counts["error"], counts["warning"], counts["info"], len(fmt)))
    sys.exit(1)
if rc != 0:
    for e in errors[-15:]:
        print(e)
    print("The build failed without a diagnostic (exit %d); the full log is %s." % (rc, log))
    sys.exit(rc)
print("No issues found in %s." % what)
sys.exit(0)
PY
out=$?
[[ $out == 0 || $out == 1 ]] && rm -rf "$work"
exit $out
