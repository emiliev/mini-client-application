#!/bin/bash
# T-0093: re-check the two upstream candidates at rules_dart-v0.44.0 / rules_flutter-v0.49.0, in a clone.
C=/tmp/mc-T-0093-u0006/mc
BZ=(<home>/projects/flutter/mini-client/.claude/worktrees/agent-a6776df9002928839/tool/bazelw --output_base=/tmp/mc-ob-T-0093-probe)
cd "$C" || exit 1
B() { "${BZ[@]}" "$@" --curses=no --color=no --noshow_progress; }
echo "# candidate 1: an l10n.yaml brings gen-l10n into the build, with no opt-out"
cp feature/creators/creators_search/l10n.gen.yaml feature/creators/creators_search/l10n.yaml
echo "- query for the implicit target: $(B query 'attr(name, "_gen_l10n", //feature/creators/creators_search:all)' 2>/dev/null | tr '\n' ' ')"
echo "- FlutterGenL10n actions for creators_search's library: $(B aquery 'mnemonic("FlutterGenL10n", deps(//feature/creators/creators_search:creators_search))' --output=summary 2>/dev/null | grep -E 'FlutterGenL10n' | tr -s ' ')"
rm feature/creators/creators_search/l10n.yaml
echo "- opt-out in flutter/private/flutter_gen_l10n.bzl (attribute or flag): $(grep -c -i -E 'opt.?out|no_l10n|l10n *= *False' /tmp/mc-ob-T-0093-eng/external/ai_rules_flutter+/flutter/private/flutter_gen_l10n.bzl) matches"
echo
echo "# candidate 2: a flutter_library without its own pubspec.yaml in data silently loses its assets"
count() {
  B build --config=sim //app/mini_client:mini_client_ios > /tmp/mc-T-0093-probe-build.log 2>&1 || { echo "build failed"; return; }
  unzip -l bazel-bin/app/mini_client/mini_client_ios.ipa | grep -c 'packages/mc_fixtures_media/assets/'
}
echo "- mc_fixtures_media files in the app, as committed: $(count)"
cp app/wiring/app_core/BUILD.bazel /tmp/mc-T-0093-appcore.bak
python3 -I -c "
p='app/wiring/app_core/BUILD.bazel'; s=open(p).read()
s=s.replace('    data = [\"pubspec.yaml\"],\n','',1); open(p,'w').write(s)"
echo "- without app_core's pubspec in data: $(count) (build: $(grep -c -E '^ERROR' /tmp/mc-T-0093-probe-build.log) errors, $(grep -c -i -E 'warning.*(pubspec|asset)' /tmp/mc-T-0093-probe-build.log) asset warnings)"
cp /tmp/mc-T-0093-appcore.bak app/wiring/app_core/BUILD.bazel
echo "- restored: $(count)"
git status --short | wc -l | sed 's/^/- dirty files after the probes: /'
"${BZ[@]}" shutdown >/dev/null 2>&1
