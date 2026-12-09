#!/bin/bash
# T-0093 before/after collection (counts and lists only, no timings):
#   - gate (a): test targets and JUnit cases from every testlogs directory;
#   - gate (c): the sim app's flutter_assets per environment (decoded AssetManifest, FontManifest, app_config);
#   - action counts per mnemonic: `test //...` (with the analyze/format groups, as .bazelrc sets them) and the
#     app build; kernel-family actions per test target and per configuration (for T-0094).
#   collect.sh <tree> <output_base> <out dir>
set -uo pipefail
TREE="$1"; OB="$2"; OUT="$3"
SP="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BZ=(<home>/projects/flutter/mini-client/.claude/worktrees/agent-a6776df9002928839/tool/bazelw "--output_base=$OB")
mkdir -p "$OUT"
cd "$TREE" || exit 1
B() { "${BZ[@]}" "$@" --curses=no --color=no --noshow_progress; }
echo "lockfile lines: $(wc -l < MODULE.bazel.lock | tr -d ' ')" > "$OUT/lockfile.txt"

# (a)
B query 'tests(//...)' 2>/dev/null | sort > "$OUT/test-targets.txt"
B test --keep_going --remote_download_outputs=all //... > "$OUT/test-run.log" 2>&1; echo "test exit=$?" >> "$OUT/test-run.log"
python3 -I "$SP/junit_reader.py" "$(B info output_path 2>/dev/null)" "$OUT/test-targets.txt" > "$OUT/junit-cases.txt" 2> "$OUT/junit-dirs.txt"

# (c)
for env in dev e2e perf; do
  B build --config=sim "--//tool/bazel/config:env=$env" //app/mini_client:mini_client_ios > "$OUT/sim-$env.log" 2>&1
  echo "build exit=$?" >> "$OUT/sim-$env.log"
  d="$(mktemp -d)"; (cd "$d" && unzip -q "$TREE/bazel-bin/app/mini_client/mini_client_ios.ipa")
  fa="$(find "$d" -type d -name flutter_assets | head -1)"
  if [[ -z "$fa" ]]; then echo "no flutter_assets" >> "$OUT/sim-$env.log"; rm -rf "$d"; continue; fi
  (cd "$fa" && find . -type f | sed 's#^\./##' | sort) > "$OUT/assets-$env.txt"
  python3 -I "$SP/decode_manifest.py" "$fa/AssetManifest.bin" > "$OUT/AssetManifest-$env.txt"
  python3 -I -c "import json,sys; print(json.dumps(json.load(open(sys.argv[1])), sort_keys=True, indent=1))" "$fa/FontManifest.json" > "$OUT/FontManifest-$env.txt"
  cp "$fa/assets/app_config.json" "$OUT/app_config-$env.json"
  rm -rf "$d"
done

# Action counts (the configured action graph, not executed spawns)
summ() { sed -n '/^Mnemonics:/,/^$/p' | grep -v '^Mnemonics:' | sed 's/^ *//' | sort; }
B aquery --config=sim 'deps(//app/mini_client:mini_client_ios)' --output=summary 2>/dev/null | summ > "$OUT/actions-app-sim.txt"
B aquery --output_groups=+dart_analyze,+dart_format 'deps(tests(//...))' --output=summary 2>/dev/null | summ > "$OUT/actions-test-all.txt"
# Kernel-family actions per configuration and per label (T-0094): DartKernel*, DartKernelLink, DartModuleCompiler*,
# FlutterKernelCompile; one line per action: mnemonic <TAB> configuration <TAB> label.
B aquery --output_groups=+dart_analyze,+dart_format 'mnemonic("DartKernel.*|DartModuleCompiler.*|FlutterKernelCompile|DartOutlineStable", deps(tests(//...)))' --output=jsonproto 2>/dev/null > "$OUT/kernel-aquery.json"
python3 -I - "$OUT/kernel-aquery.json" > "$OUT/kernel-actions.tsv" <<'EOF'
import json, sys
d = json.load(open(sys.argv[1]))
targets = {t['id']: t['label'] for t in d.get('targets', [])}
configs = {c['id']: c.get('mnemonic', c.get('checksum', '?')) for c in d.get('configuration', [])}
for a in d.get('actions', []):
    print('%s\t%s\t%s' % (a.get('mnemonic'), configs.get(a.get('configurationId'), '?'), targets.get(a.get('targetId'), '?')))
EOF
rm -f "$OUT/kernel-aquery.json"
python3 -I - "$OUT/kernel-actions.tsv" > "$OUT/kernel-summary.txt" <<'EOF'
import collections, sys
rows = [l.rstrip('\n').split('\t') for l in open(sys.argv[1]) if l.strip()]
by_mc = collections.Counter((m, c) for m, c, _ in rows)
print('# kernel-family actions in deps(tests(//...)): by mnemonic and configuration')
for (m, c), n in sorted(by_mc.items()):
    print('%-28s %-48s %6d' % (m, c, n))
labels = collections.defaultdict(set)
for m, c, l in rows:
    if m.startswith('DartKernel') and m != 'DartKernelLink':
        labels[l].add(c)
multi = sorted(l for l, cs in labels.items() if len(cs) > 1)
print('\nlabels with a DartKernel* module action: %d; in more than one configuration: %d' % (len(labels), len(multi)))
for l in multi[:40]:
    print('  %s: %s' % (l, ', '.join(sorted(labels[l]))))
EOF
"${BZ[@]}" shutdown >/dev/null 2>&1
echo done
