#!/bin/bash
# Link-family actions owned by each label in the graphs of our two dart_binary tools, before and after.
#   toolbins.sh <before tree> <before ob> <after tree> <after ob>
BZW=${MC_WORKTREE:-${MC_WORKTREE:?}}/tool/bazelw
for side in before after; do
  if [[ $side == before ]]; then T=$1; OB=$2; else T=$3; OB=$4; fi
  cd "$T" || exit 1
  for t in //tool/mc_arch_check:bin //tool/l10n_check:bin; do
    echo "== $side $t"
    "$BZW" "--output_base=$OB" aquery --noshow_progress "mnemonic('DartLinkCheck|DartKernelLink|DartCompile|DartKernel', deps($t))" --output=jsonproto 2>/dev/null \
      | python3 -I -c '
import collections, json, re, sys
d = json.load(sys.stdin)
tg = {t["id"]: t["label"] for t in d.get("targets", [])}
cf = {c["id"]: re.sub(r"-ST-[0-9a-f]+$", "-ST", c.get("mnemonic", "?")) for c in d.get("configuration", [])}
c = collections.Counter((a["mnemonic"], cf.get(a.get("configurationId")), tg.get(a.get("targetId"))) for a in d.get("actions", []) if a["mnemonic"] != "DartKernel" or "tool/" in tg.get(a.get("targetId"), ""))
for k, n in sorted(c.items()):
    print("  %d  %s  %s  %s" % (n, k[0], k[1], k[2]))
'
  done
  "$BZW" "--output_base=$OB" shutdown >/dev/null 2>&1
done
