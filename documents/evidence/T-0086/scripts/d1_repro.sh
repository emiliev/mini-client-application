#!/bin/bash
# T-0086 Verifier round, D1 on the real tree: plant a hand-written
# store_home_l10n_ext.dart; --check and write mode, for the package and for
# --all, must report it UNOWNED and keep it. Run from the repo root; the
# planted file is removed at the end.
set -u
F=feature/store/store_home/lib/src/l10n/store_home_l10n_ext.dart
printf '// hand-written, keep me\nvoid verifierProbe() {}\n' > "$F"
sum=$(shasum "$F" | cut -c1-12)
ok=1
for scope in feature/store/store_home --all; do
  for mode in --check write; do
    if [[ $mode == write ]]; then tool/gen.sh $scope > /tmp/mc-T-0086-d1.out 2>&1; else tool/gen.sh --check $scope > /tmp/mc-T-0086-d1.out 2>&1; fi
    rc=$?
    state=kept; [[ -f $F ]] || state=DELETED
    [[ -f $F && $(shasum "$F" | cut -c1-12) != "$sum" ]] && state=CHANGED
    echo "$mode $scope -> exit=$rc, file $state"
    grep -E '^(UNOWNED|ORPHAN|GEN_CHECK|Run tool|That run)' /tmp/mc-T-0086-d1.out | sed 's/^/    /'
    [[ $rc == 1 && $state == kept ]] && grep -q "^UNOWNED $F" /tmp/mc-T-0086-d1.out || ok=0
    grep -q '^ORPHAN\|^Run tool' /tmp/mc-T-0086-d1.out && ok=0
  done
done
rm -f "$F"
[[ $ok == 1 ]] && echo "D1 PASS" || { echo "D1 FAIL"; exit 1; }
