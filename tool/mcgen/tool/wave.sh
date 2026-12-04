#!/bin/bash
# tool/mcgen/tool/wave.sh: the T-0087 wave driver. For a list of catalogue
# features (or a domain group), in the checkout or a throwaway copy of it:
#   1. mcgen fixtures                 (the catalogue resources' mocked domains)
#   2. mcgen spec synth <module>...   (kept when a spec exists, unless --resynth)
#   3. mcgen gen <module>...          (its analysis, F-0080, and tool/gen.sh on
#                                      each module it writes, ADR-0019)
#   4. mcgen wire; mcgen buildgen     (the shared glue and the BUILD files)
#   5. tool/gen.sh <the modules and the wiring groups>, once more: wire can
#      change a module's injectable config and a group's routes
#   6. fvm dart pub get --offline     (new workspace members; the lockfile must not change)
#   7. bazel build --config=lint and bazel test over the modules (--keep_going)
#   8. with --app: the sim app build and //app/... tests (the catalogue screen)
#   9. the idempotence checks: gen --check, wire --check, buildgen --check,
#      fixtures --check, tool/gen.sh --check --since <the wave's base> (what
#      changed since it and its dependents; --base, default the merge base
#      with origin/main), and
#      tool/gen.sh --check --all once
# and reports, per module: synthesised, generated, analysed, lint-clean,
# tests passed, and LOC by class (tool/loc). Counts only, no times.
#
#   tool/mcgen/tool/wave.sh [--copy] [--keep-copy] [--resynth] [--seed N] [--app]
#       [--plan] [--base REF] [--output-base DIR] [--out FILE] [--logs DIR]
#       (<module>... | --group <group>)
#
# --logs DIR copies every step's log there when the wave ends, stopped or not.
#
# --plan lists the modules and what the wave would do with each, and writes
# nothing (the copy is not made).
#
# --copy works in a temp copy of every tracked and untracked (not ignored)
# file, deleted afterwards (the copy's Bazel server is shut down), so the
# checkout is never written: the T-0087-AC3 proof. Without --copy the wave
# writes the checkout (part 2's waves). Exit 0 only when every step and every
# module passed.
set -uo pipefail
REPO="$(git -C "$(dirname "${BASH_SOURCE[0]}")" rev-parse --show-toplevel)"
cd "$REPO" || exit 2
read -r -a DART <<< "${MC_DART:-fvm dart}"

COPY=0; KEEP=0; RESYNTH=0; APP=0; PLAN=0; BASE=""; SEED=""; OUT=""; GROUP=""; OB=""; LOGS=""
MODULES=()
while [[ $# -gt 0 ]]; do
  case "$1" in
    --copy) COPY=1; shift ;;
    --keep-copy) KEEP=1; shift ;;
    --logs) LOGS="$2"; shift 2 ;;
    --resynth) RESYNTH=1; shift ;;
    --plan) PLAN=1; shift ;;
    --app) APP=1; shift ;;
    --seed) SEED="$2"; shift 2 ;;
    --out) OUT="$2"; shift 2 ;;
    --group) GROUP="$2"; shift 2 ;;
    --output-base) OB="$2"; shift 2 ;;
    --base) BASE="$2"; shift 2 ;;
    -*) echo "wave.sh: unknown option $1" >&2; exit 64 ;;
    *) MODULES+=("$1"); shift ;;
  esac
done
if [[ -n "$GROUP" && ${#MODULES[@]} -gt 0 ]] || [[ -z "$GROUP" && ${#MODULES[@]} -eq 0 ]]; then
  echo "wave.sh: name modules or one --group, not both" >&2
  exit 64
fi

ROOT="$REPO"
if [[ "$COPY" == 1 ]]; then
  ROOT="$(mktemp -d "/tmp/mc-wave-copy-XXXXXX")"
fi
OB="${OB:-/tmp/mc-ob-wave-$(printf '%s' "$ROOT" | shasum | cut -c1-10)}"
LOG="$(mktemp -d "/tmp/mc-wave-log-XXXXXX")"
REPORT="$LOG/report.md"
: > "$REPORT"
cleanup() {
  if [[ -f "$LOG/bazel.used" ]]; then
    (cd "$ROOT" 2>/dev/null && "$REPO/tool/bazelw" --output_base="$OB" shutdown >/dev/null 2>&1)
  fi
  if [[ "$COPY" == 1 && "$KEEP" == 0 ]]; then rm -rf "$ROOT"; fi
  # --logs: the step logs outlive the run, a stopped one too.
  if [[ -n "$LOGS" ]]; then
    mkdir -p "$LOGS" && cp "$LOG"/*.log "$LOG"/*.md "$LOGS"/ 2>/dev/null
  fi
  rm -rf "$LOG"
}
trap cleanup EXIT
report() { printf '%s\n' "$@" >> "$REPORT"; }
plain() { tr '\r' '\n' < "$1"; }
mcg() { (cd "$REPO/tool/mcgen" && "${DART[@]}" run bin/mcgen.dart "$@" --root "$ROOT"); }
bz() { touch "$LOG/bazel.used"; (cd "$ROOT" && "$REPO/tool/bazelw" --output_base="$OB" "$@"); }
rc=0
# Per-module state in files: bash 3.2 (macOS /bin/bash) has no associative arrays.
put() { printf '%s' "$3" > "$LOG/state.$1.$2"; }
get() { cat "$LOG/state.$1.$2" 2>/dev/null || printf '%s' "${3:-}"; }
# Wall-clock seconds per step (TL, wave 3): where a wave spends its time as
# the tree grows. Not a quiet-machine measurement.
timing() { printf '| %s | %s |\n' "$1" "$2" >> "$LOG/timings.md"; }
step() {  # step <label> <log name> <command...>
  local label="$1" name="$2"; shift 2
  local start=$SECONDS
  if "$@" > "$LOG/$name.log" 2>&1; then
    timing "$label" "$((SECONDS - start))"
    report "- PASS: $label ($((SECONDS - start)) s)"
    return 0
  fi
  timing "$label (failed)" "$((SECONDS - start))"

  # The errors first (an analyzer issue can sit far above the summary),
  # then the end of the log.
  report "- **FAIL**: $label ($((SECONDS - start)) s)" '```' \
    "$(plain "$LOG/$name.log" | grep -E '^ERROR: |^ +(info|warning|error) - |FAILED' | grep -v 'Build did NOT complete' | head -20)" \
    '...' "$(plain "$LOG/$name.log" | tail -15)" '```'
  rc=1
  return 1
}

report "# mcgen wave" "" \
  "HEAD \`$(git rev-parse --short HEAD)\`; $([[ "$COPY" == 1 ]] && echo "a throwaway copy (deleted afterwards)" || echo "the checkout")" ""

if [[ "$COPY" == 1 ]]; then
  # Tracked and untracked files, minus deleted ones (macOS rsync has no
  # --ignore-missing-args), plus the resolved workspace for the analysis.
  git ls-files -co --exclude-standard -z \
    | python3 -I -c 'import os, sys; sys.stdout.buffer.write(b"\0".join(n for n in sys.stdin.buffer.read().split(b"\0") if n and os.path.lexists(n)))' \
    | rsync -a --from0 --files-from=- ./ "$ROOT/"
  mkdir -p "$ROOT/.dart_tool"
  cp .dart_tool/package_config.json .dart_tool/package_graph.json "$ROOT/.dart_tool/"
  report "- the copy: $(find "$ROOT" -type f | wc -l | tr -d ' ') files"
fi

# The modules: named, or the group's features that are not built, and each
# one's archetype, from `mcgen catalogue list` (which knows a renamed row by
# its tree path, so `auth_signin` is built and `auth_sign_in` never listed).
if ! mcg catalogue list > "$LOG/catalogue.txt" 2> "$LOG/catalogue.err"; then
  cat "$LOG/catalogue.err" >&2
  exit 1
fi
while read -r m a _; do put "$m" arch "$a"; done < "$LOG/catalogue.txt"
if [[ -n "$GROUP" ]]; then
  if ! mcg catalogue list --group "$GROUP" --unbuilt > "$LOG/group.txt" 2> "$LOG/catalogue.err"; then
    cat "$LOG/catalogue.err" >&2
    exit 64
  fi
  # A group's interactive features need their hand-written engines first
  # (F-0078): the wave skips them and lists them. Name one to synthesise its
  # spec skeleton.
  SKIPPED=()
  while read -r m a _; do
    if [[ "$a" == IX ]]; then SKIPPED+=("$m"); else MODULES+=("$m"); fi
  done < "$LOG/group.txt"
  if [[ ${#SKIPPED[@]} -gt 0 ]]; then
    report "- skipped, interactive (a hand-written engine first, F-0078): ${SKIPPED[*]}"
  fi
fi
for m in ${MODULES[@]+"${MODULES[@]}"}; do
  if [[ -z "$(get "$m" arch)" ]]; then
    echo "wave.sh: $m is not a catalogue feature (mcgen catalogue list)" >&2
    exit 64
  fi
done
if [[ ${#MODULES[@]} -eq 0 ]]; then
  report "- no module to generate (every feature of the group is built)" "" "**PASS: wave**"
  cat "$REPORT"
  exit 0
fi
report "- modules (${#MODULES[@]}): ${MODULES[*]}" ""
if [[ "$PLAN" == 1 ]]; then
  # What the wave would do, without writing anything.
  for m in "${MODULES[@]}"; do
    if [[ "$(get "$m" arch)" == IX ]]; then
      report "- $m (IX): spec skeleton only; hand work before it builds"
    else
      report "- $m ($(get "$m" arch)): synth, gen, wire, buildgen, Bazel"
    fi
  done
  cat "$REPORT"
  exit 0
fi

# The tree's size before the wave (tool/loc), for the report.
(cd "$REPO/tool/loc" && "${DART[@]}" pub get --offline > /dev/null 2>&1 && "${DART[@]}" run bin/loc.dart "$ROOT" --include-untracked --json "$LOG/loc_before.json" > "$LOG/loc_before.log" 2>&1)

step "mcgen fixtures" fixtures mcg fixtures

synth_start=$SECONDS
for m in "${MODULES[@]}"; do
  args=(spec synth)
  [[ -n "$SEED" ]] && args+=(--seed "$SEED")
  [[ "$RESYNTH" == 1 ]] && args+=(--force)
  if mcg "${args[@]}" "$m" > "$LOG/synth-$m.log" 2>&1; then
    put "$m" synth yes
  elif grep -q "exists; pass --force" "$LOG/synth-$m.log"; then
    put "$m" synth kept
  else
    put "$m" synth no
    report "- **FAIL**: spec synth $m" '```' "$(tail -5 "$LOG/synth-$m.log")" '```'
    rc=1
  fi
  # An interactive module is its engine (F-0078): whatever this run's synth
  # said (a second run only sees "exists"), it is hand work, never generated.
  if [[ "$(get "$m" arch)" == IX ]]; then
    put "$m" synth "$(get "$m" synth), hand work"
    report "- $m (IX) needs hand work before it builds (the engine, its pages, the test env; F-0078)"
    grep "needs hand work" "$LOG/synth-$m.log" | sed 's/^.*needs hand work: /  - /' >> "$REPORT"
  fi
done

timing "mcgen spec synth (${#MODULES[@]} module(s))" "$((SECONDS - synth_start))"
GENNED=()
for m in "${MODULES[@]}"; do
  s="$(get "$m" synth no)"
  if [[ "$s" == yes || "$s" == kept ]]; then GENNED+=("$m"); fi
done
if [[ ${#GENNED[@]} -gt 0 ]]; then
  step "mcgen gen (with analysis) ${#GENNED[@]} module(s)" gen mcg gen "${GENNED[@]}"
  for m in "${GENNED[@]}"; do
    if grep -Eq "(^|/)$m(/mcgen.yaml)?: .*error|^  $m: " "$LOG/gen.log"; then put "$m" gen no; else put "$m" gen yes; fi
  done
fi
step "mcgen wire" wire mcg wire
step "mcgen buildgen" buildgen mcg buildgen
# The packages whose generated code the wave changes: its modules and the
# wiring groups (wire rewrites their routes and DI).
GENDIRS=()
for m in ${GENNED[@]+"${GENNED[@]}"}; do
  d="$(cd "$ROOT" && find feature -mindepth 2 -maxdepth 2 -type d -name "$m" | head -1)"
  if [[ -n "$d" ]]; then GENDIRS+=("$d"); fi
done
for d in "$ROOT"/app/wiring/*_wiring; do GENDIRS+=("app/wiring/$(basename "$d")"); done
if [[ ! -x "$ROOT/tool/gen.sh" ]]; then
  report "- **FAIL**: tool/gen.sh is missing (ADR-0019)"
  rc=1
else
  step "tool/gen.sh on ${#GENDIRS[@]} package(s), after wire (ADR-0019)" gensh bash -c "cd '$ROOT' && tool/gen.sh ${GENDIRS[*]}"
fi
before_lock="$(shasum "$ROOT/pubspec.lock" | cut -d' ' -f1)"
step "fvm dart pub get --offline" pubget bash -c "cd '$ROOT' && ${DART[*]} pub get --offline"
if [[ "$(shasum "$ROOT/pubspec.lock" | cut -d' ' -f1)" != "$before_lock" ]]; then
  report "- **FAIL**: pubspec.lock changed (a module needs a package the lockfile lacks)"
  rc=1
fi

# Bazel over the modules that generated.
PATTERNS=()
for m in "${MODULES[@]}"; do
  d="$(cd "$ROOT" && find feature -mindepth 2 -maxdepth 2 -type d -name "$m" | head -1)"
  put "$m" dir "$d"
  if [[ -n "$d" && "$(get "$m" gen no)" == yes ]]; then PATTERNS+=("//$d/..."); fi
done
if [[ ${#PATTERNS[@]} -gt 0 ]]; then
  step "bazel build --config=lint (mc_analysis, format)" lint bz build --config=lint --keep_going "${PATTERNS[@]}"
  step "bazel test (uncached)" test bz test --keep_going --nocache_test_results --test_output=errors "${PATTERNS[@]}"
fi
if [[ "$APP" == 1 ]]; then
  step "bazel build --config=sim //app/mini_client:mini_client_ios" app bz build --config=sim //app/mini_client:mini_client_ios
  step "bazel test //app/... (the catalogue screen opens every wired flow)" apptest bz test --keep_going --test_output=errors //app/...
  plain "$LOG/apptest.log" | grep -E "^//app/\S+ +(\(cached\) )?(PASSED|FAILED)" | sed 's/^/  - /' >> "$REPORT"
fi

if [[ ${#GENNED[@]} -gt 0 ]]; then
  step "mcgen gen --check (idempotent)" gencheck mcg gen --check "${GENNED[@]}"
fi
step "mcgen wire --check" wirecheck mcg wire --check
step "mcgen buildgen --check" buildgencheck mcg buildgen --check
step "mcgen fixtures --check" fixturescheck mcg fixtures --check
if [[ -x "$ROOT/tool/gen.sh" ]]; then
  if [[ "$COPY" == 1 ]]; then
    # A copy has no git history to diff against: its packages, by name.
    step "tool/gen.sh --check on the wave's packages" genshcheck bash -c "cd '$ROOT' && tool/gen.sh --check ${GENDIRS[*]}"
  else
    if [[ -z "$BASE" ]]; then
      BASE="$(git merge-base HEAD origin/main 2>/dev/null || git rev-parse HEAD)"
    fi
    step "tool/gen.sh --check --since ${BASE:0:10} (changed packages and their dependents)" genshcheck bash -c "cd '$ROOT' && tool/gen.sh --check --since '$BASE'"
    grep -h "GEN_SINCE" "$LOG/genshcheck.log" | sed 's/^/  - /' >> "$REPORT"
  fi
  step "tool/gen.sh --check --all" genshall bash -c "cd '$ROOT' && tool/gen.sh --check --all"
fi

# LOC by class (tool/loc), per module.
(cd "$REPO/tool/loc" && "${DART[@]}" pub get --offline > /dev/null 2>&1 && "${DART[@]}" run bin/loc.dart "$ROOT" --include-untracked --json "$LOG/loc.json" > "$LOG/loc.log" 2>&1)

if [[ -f "$LOG/timings.md" ]]; then
  report "" "## Wall-clock time per step (seconds)" "" "| step | s |" "|---|---|"
  cat "$LOG/timings.md" >> "$REPORT"
fi
report "" "## Per module" "" \
  "| module | archetype | synth | gen + analysis | lint | tests passed | source hand / scaffold | test hand / scaffold | generated (tool/loc counts it per tree, below) |" \
  "|---|---|---|---|---|---|---|---|---|"
for m in "${MODULES[@]}"; do
  d="$(get "$m" dir)"
  lint="-"; tests="-"
  if [[ -n "$d" && "$(get "$m" gen no)" == yes ]]; then
    if plain "$LOG/lint.log" | grep -q "ERROR: .*/$d/BUILD.bazel"; then lint="**fail**"; else lint="clean"; fi
    passed="$(plain "$LOG/test.log" | grep -Ec "^//$d:\S+ +(\(cached\) )?PASSED")"
    total="$(plain "$LOG/test.log" | grep -Ec "^//$d:\S+ +(\(cached\) )?(PASSED|FAILED|FAILED TO BUILD|NO STATUS)")"
    tests="$passed / $total"
    [[ "$passed" != "$total" || "$total" == 0 ]] && rc=1
    [[ "$lint" != clean ]] && rc=1
  fi
  loc="$(python3 -I - "$LOG/loc.json" "$m" <<'PY'
import json, sys
try:
    d = json.load(open(sys.argv[1]))
except Exception:
    print('- | - | -'); sys.exit()
mods = d.get('modules', [])
if isinstance(mods, dict):
    mods = [dict(v, name=k) for k, v in mods.items()]
m = next((x for x in mods if x.get('name') == sys.argv[2]), None)
if m is None:
    print('- | - | -'); sys.exit()
s, t = m.get('source', {}), m.get('test', {})
g = m.get('generated', {})
gen = (sum(v for v in g.values() if isinstance(v, int)) if isinstance(g, dict) else g) if 'generated' in m else '-'
print(f"{s.get('hand', 0)} / {s.get('scaffold', 0)} | {t.get('hand', 0)} / {t.get('scaffold', 0)} | {gen}")
PY
)"
  arch="$(grep -m1 '^archetype:' "$ROOT/${d:-/nonexistent}/mcgen.yaml" 2>/dev/null | cut -d' ' -f2)"
  report "| $m | ${arch:--} | $(get "$m" synth no) | $(get "$m" gen -) | $lint | $tests | $loc |"
done

# The wave's size, for the profiling campaign: packages and LOC by class of
# the whole tree after the wave (tool/loc), so waves can be compared.
python3 -I - "$LOG/loc_before.json" "$LOG/loc.json" >> "$REPORT" <<'PY'
import json, sys
def load(path):
    try:
        d = json.load(open(path))
    except Exception:
        return None
    mods = d.get('modules', [])
    if isinstance(mods, dict):
        mods = list(mods.values())
    real = [m for m in mods if not m.get('synthetic')]
    tiers = {}
    for m in real:
        tiers[m.get('tier', '?')] = tiers.get(m.get('tier', '?'), 0) + 1
    rows = {'packages': len(real)}
    for t, n in tiers.items():
        rows['packages.' + t] = n
    def flat(prefix, v):
        if isinstance(v, dict):
            for k, x in v.items():
                yield from flat(prefix + [k], x)
        elif isinstance(v, int):
            yield ('.'.join(prefix), v)
    for k, v in flat([], d.get('totals', {})):
        if k != 'packages':
            rows[k] = v
    return rows
b, a = load(sys.argv[1]), load(sys.argv[2])
print('\n## The tree before and after the wave (tool/loc)\n')
if a is None:
    print('(tool/loc did not run)'); sys.exit()
b = b or {}
print('| class | before | after | change |')
print('|---|---|---|---|')
for k in sorted(set(a) | set(b)):
    x, y = b.get(k, 0), a.get(k, 0)
    print('| %s | %d | %d | %+d |' % (k, x, y, y - x))
PY

if [[ ${#PATTERNS[@]} -gt 0 && -f "$LOG/test.log" ]]; then
  report "" "## Test targets" "" '```'
  plain "$LOG/test.log" | grep -E "^//feature/\S+ +(\(cached\) )?(PASSED|FAILED)" >> "$REPORT"
  plain "$LOG/test.log" | grep -E "Executed [0-9]+ out of" >> "$REPORT"
  report '```'
fi
if [[ "$COPY" == 1 && "$KEEP" == 1 ]]; then report "" "The copy is kept at \`$ROOT\`."; fi
if [[ "$rc" == 0 ]]; then report "" "**PASS: wave**"; else report "" "**FAIL: wave**"; fi
cat "$REPORT"
if [[ -n "$OUT" ]]; then mkdir -p "$(dirname "$OUT")"; cp "$REPORT" "$OUT"; fi
exit "$rc"
