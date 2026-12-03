#!/bin/bash
# dep.sh <probe tree> <clean tree>: a dependency's type that dependents' generated code embeds.
# ApiPage.fromJson (utility/mc_api_client) becomes hand-written and non-generic; its own
# generator still succeeds, and retrofit in four features calls fromJson differently.
T="$1"; REF="$2"; C=utility/mc_api_client
cd "$T" || exit 1
F=$C/lib/src/api_page.dart python3 -I -c '
import os; f=os.environ["F"]; t=open(f).read()
a="@JsonSerializable(genericArgumentFactories: true)"
b="  factory ApiPage.fromJson(\n    Map<String, dynamic> json,\n    T Function(Object? json) fromJsonT,\n  ) => _$ApiPageFromJson(json, fromJsonT);"
assert a in t and b in t
t=t.replace(a, "@JsonSerializable(genericArgumentFactories: true, createFactory: false)").replace(b, "  factory ApiPage.fromJson(Map<String, dynamic> json) =>\n      throw UnimplementedError();")
open(f,"w").write(t)'
chk() { echo "=== --check $*"; tool/gen.sh --check "$@" > /tmp/mc-verify-dep.out 2>&1; echo "  exit=$?"; grep -E "^(STALE|MISSING|ORPHAN|UNOWNED|GEN_CHECK|gen:)" /tmp/mc-verify-dep.out | sed 's/^/    /'; }
chk $C
chk feature/store/store_home
chk --all
echo "=== write mode for the dependency only, then --check --all"
tool/gen.sh $C > /tmp/mc-verify-dep.out 2>&1; echo "  gen $C exit=$?"; grep "^GEN" /tmp/mc-verify-dep.out | sed 's/^/    /'
chk $C
chk --all
rsync -a --delete --exclude .dart_tool --exclude build "$REF/$C/" "$T/$C/"
diff -rq -x .dart_tool -x build "$REF/$C" "$T/$C" >/dev/null && echo "  restored: $C identical to the clean tree"
echo "=== done"
