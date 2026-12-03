#!/bin/bash
# probes.sh <probe tree> <clean reference tree> : item 4 staleness probes.
# Each probe: edit without regenerating, `tool/gen.sh --check <pkg>`, regenerate, check
# again, restore the package from the clean tree and prove it is identical.
T="$1"; REF="$2"
cd "$T" || exit 1
restore() { for d in "$@"; do rsync -a --delete --exclude .dart_tool --exclude build "$REF/$d/" "$T/$d/"; done; }
clean() { for d in "$@"; do if diff -rq -x .dart_tool -x build "$REF/$d" "$T/$d" >/dev/null; then echo "  restored: $d identical to the clean tree"; else echo "  NOT RESTORED: $d"; diff -rq -x .dart_tool -x build "$REF/$d" "$T/$d"; fi; done; }
probe() { # name, regen(1/0), pkgs... ; the edit was already applied
  local name=$1 regen=$2; shift 2
  echo "=== $name"
  tool/gen.sh --check "$@" > /tmp/mc-verify-probe.out 2>&1; local rc=$?
  echo "  --check exit=$rc"; grep -E "^(STALE|MISSING|ORPHAN|UNOWNED|GEN_CHECK|gen:)" /tmp/mc-verify-probe.out | sed 's/^/    /'
  if [[ $regen == 1 ]]; then
    tool/gen.sh "$@" > /tmp/mc-verify-probe.out 2>&1; echo "  regenerate exit=$?"; grep -E "^(GEN|UNOWNED|gen:)" /tmp/mc-verify-probe.out | sed 's/^/    /'
    tool/gen.sh --check "$@" > /tmp/mc-verify-probe.out 2>&1; echo "  --check after regenerate exit=$?"; grep -E "^(STALE|MISSING|ORPHAN|UNOWNED|GEN_CHECK)" /tmp/mc-verify-probe.out | sed 's/^/    /'
  fi
}
py() { python3 -I -c "$1"; }
edit() { # file, python regex, replacement (re.sub, count 1)
  F="$1" A="$2" B="$3" python3 -I -c 'import os,re,sys; f=os.environ["F"]; t=open(f).read(); n=re.sub(os.environ["A"], os.environ["B"], t, count=1, flags=re.M|re.S); assert n!=t, "edit did not apply to "+f; open(f,"w").write(n)'
}

S=feature/store/store_home
edit $S/lib/src/domain/model/store.dart 'const factory Product\(\{' 'const factory Product({\n    int? verifierProbe,'
probe "freezed: field added to Product ($S/lib/src/domain/model/store.dart)" 1 $S
restore $S; clean $S

C=utility/mc_api_client
edit $C/lib/src/api_page.dart '    required this.results,\n  \}\);' '    required this.results,\n    this.verifierProbe,\n  });\n\n  final int? verifierProbe;'
probe "json_serializable: field added to ApiPage ($C/lib/src/api_page.dart)" 1 $C
restore $C; clean $C

D=feature/comics/comics_details
edit $D/lib/src/domain/api/comics_details_api.dart "  @GET\('v1/comics/\{id\}'\)" "  @GET('v1/verifier/probe')\n  Future<FavouriteDto> verifierProbe();\n\n  @GET('v1/comics/{id}')"
probe "retrofit: method added to ComicsDetailsApi ($D/lib/src/domain/api/comics_details_api.dart)" 1 $D
restore $D; clean $D

edit $S/lib/src/domain/repository/store_home_repository.dart 'const StoreHomeRepository\(this._api\);' 'const StoreHomeRepository(this._api, this.verifierProbe);\n  final StoreHomeApi verifierProbe;'
probe "injectable: constructor parameter added to StoreHomeRepository" 1 $S
restore $S; clean $S

A=app/mini_client
edit $A/lib/src/router/app_routes.dart 'const PlaceholderRoute\(\{required this.id\}\);\n\n  final int id;' 'const PlaceholderRoute({required this.id, this.verifierProbe});\n\n  final int id;\n  final String? verifierProbe;'
probe "go_router_builder: query parameter added to PlaceholderRoute ($A/lib/src/router/app_routes.dart)" 1 $A
restore $A; clean $A

edit $S/lib/src/l10n/store_home_en.arb '^\{' '{\n  "verifierProbe": "Verifier probe",'
probe "gen-l10n: string added to store_home_en.arb" 1 $S
restore $S; clean $S

edit $S/test/feature/store_home.feature '  @T-0056-AC1\n  Scenario: Signed out, the cart summary is hidden and nothing asks for it\n    When I open the store\n' '  Scenario: Verifier probe scenario\n    When I open the store\n\n  @T-0056-AC1\n  Scenario: Signed out, the cart summary is hidden and nothing asks for it\n    When I open the store\n'
probe "BDD: scenario added to store_home.feature" 1 $S
restore $S; clean $S

rm $S/lib/src/domain/model/store.freezed.dart
probe "deleted generated file store.freezed.dart" 1 $S
restore $S; clean $S

rm $S/test/feature/store_home_l10n.feature
probe "deleted input store_home_l10n.feature (orphan store_home_l10n_test.dart)" 1 $S
restore $S; clean $S

rm $S/lib/src/l10n/store_home_de.arb
probe "deleted input store_home_de.arb (orphan store_home_l10n_de.dart)" 1 $S
restore $S; clean $S

echo; echo "##### attempts to fool the guard"
touch $S/lib/src/domain/model/store.dart $S/lib/src/domain/model/store.freezed.dart
probe "touch an input and its output (no content change): must pass" 0 $S
restore $S; clean $S

edit $S/lib/src/domain/model/store.dart 'const factory Product\(\{' 'const   factory   Product(  {'
probe "whitespace-only change inside an input's freezed constructor" 0 $S
restore $S; clean $S

edit $S/test/feature/store_home.feature '    When I open the store\n' '    When   I open the store   \n'
probe "whitespace-only change inside a .feature step line" 0 $S
restore $S; clean $S

# A dependency's type embedded in dependents' generated code: ApiPage.fromJson loses
# genericArgumentFactories, so retrofit in store_home (and 3 others) emits other code.
edit $C/lib/src/api_page.dart '@JsonSerializable\(genericArgumentFactories: true\)' '@JsonSerializable(genericArgumentFactories: false)'
edit $C/lib/src/api_page.dart '  factory ApiPage.fromJson\(\n    Map<String, dynamic> json,\n    T Function\(Object\? json\) fromJsonT,\n  \) => _\$ApiPageFromJson\(json, fromJsonT\);' '  factory ApiPage.fromJson(Map<String, dynamic> json) => throw UnimplementedError();'
probe "dependency change, --check of the dependent only ($S)" 0 $S
probe "dependency change, --check of the dependency only ($C)" 0 $C
probe "dependency change, --check of both ($C $S)" 0 $C $S
probe "dependency change, --check --all" 0 --all
restore $C; clean $C
echo "=== done"
