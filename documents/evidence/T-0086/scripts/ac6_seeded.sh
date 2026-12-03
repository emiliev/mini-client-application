#!/bin/bash
# T-0086-AC6: six seeded edits to generator inputs, made without regenerating,
# must each make `tool/gen.sh --check --all` fail naming the stale file; after
# `tool/gen.sh` on the edited packages it passes again.
#   ac6_seeded.sh <tree>   (a scratch git worktree at the commit under test;
#                           its edits are reverted at the end)
set -u
T="${1:?usage: ac6_seeded.sh <scratch worktree>}"
cd "$T" || exit 2
[ -z "$(git status --porcelain)" ] || { echo "$T is not clean" >&2; exit 2; }
CL=feature/characters/characters_list
UW=app/wiring/universe_wiring
edit() { /usr/bin/python3 -I -c 'import sys; p,a,b=sys.argv[1:4]; s=open(p).read(); assert s.count(a)==1, (p,a); open(p,"w").write(s.replace(a,b))' "$@"; }

echo "== the six edits"
# 1. a freezed model gains a field
edit $CL/lib/src/domain/model/character.dart '    required ApiImage image,
  }) = _Character;' '    required ApiImage image,
    String? nickname,
  }) = _Character;'
# 2. an ARB message changes
edit $CL/lib/src/l10n/characters_list_en.arb '"charactersListTitle": "Characters",' '"charactersListTitle": "All characters",'
# 3. a typed route changes its path
edit $UW/lib/src/routes/characters_routes.dart "  path: '/characters'," "  path: '/heroes',"
# 4. an injectable constructor takes another dependency
edit $CL/lib/src/domain/repository/characters_list_repository.dart '  const CharactersListRepository(this._api);

  final CharactersListApi _api;' '  const CharactersListRepository(this._api, this._clock);

  final CharactersListApi _api;
  final Object _clock;'
# 5. a retrofit endpoint changes
edit $CL/lib/src/domain/api/characters_list_api.dart "  @GET('v1/characters')" "  @GET('v2/characters')"
# 6. a .feature scenario is renamed
edit $CL/test/feature/characters_list.feature '  Scenario: The first page lists 30 characters in name order' '  Scenario: The first page lists thirty characters in name order'
git status --short

echo "== tool/gen.sh --check --all (must fail, naming each stale file)"
tool/gen.sh --check --all > /tmp/mc-T-0086-ac6-check1.log 2>&1
rc1=$?
cat /tmp/mc-T-0086-ac6-check1.log
echo "exit=$rc1"

echo "== tool/gen.sh on the two edited packages, then --check --all (must pass)"
tool/gen.sh $CL $UW
tool/gen.sh --check --all > /tmp/mc-T-0086-ac6-check2.log 2>&1
rc2=$?
tail -2 /tmp/mc-T-0086-ac6-check2.log
echo "exit=$rc2"
git status --short

echo "== revert"
git checkout -q -- .
git clean -fdq -- feature app
[ -z "$(git status --porcelain)" ] && echo "tree clean again"

ok=1
[ "$rc1" = 1 ] || ok=0
[ "$rc2" = 0 ] || ok=0
for f in $CL/lib/src/domain/model/character.freezed.dart \
         $CL/lib/src/l10n/characters_list_l10n_en.dart \
         $UW/lib/src/routes/characters_routes.g.dart \
         $CL/lib/src/di/di_initializer.config.dart \
         $CL/lib/src/domain/api/characters_list_api.g.dart \
         $CL/test/feature/characters_list_test.dart; do
  if grep -qx "STALE $f" /tmp/mc-T-0086-ac6-check1.log; then echo "named: $f"; else echo "NOT NAMED: $f"; ok=0; fi
done
[ "$ok" = 1 ] && echo "T-0086-AC6 PASS" || { echo "T-0086-AC6 FAIL"; exit 1; }
