#!/bin/bash
# tool/e2e/prepare_pub_project.sh: make an app runnable by `flutter drive`
# (pub mode) in a scratch copy of the repo, so tool/e2e_ios.sh can drive it.
#
# Why: the repo builds with Bazel and the apps have no Xcode project, but
# tool/e2e_ios.sh runs `flutter drive`. The generated code is committed
# (ADR-0019), so no Bazel run is needed. Without touching the working tree:
#   1. copies the tracked and new-but-not-ignored files of the repo to <out>
#      (git's own list: no .git, bazel-*, documents, build);
#   2. bundles tool/bazel/config/<env>.json as assets/app_config.json, as the
#      Bazel genrule does (R13);
#   3. runs `flutter create --platforms=ios` for the Xcode project (it never
#      overwrites an existing file) and `flutter pub get`.
#
#   tool/e2e/prepare_pub_project.sh --app app/mini_client --out /tmp/x [--env e2e]
# (`--bazel-target <label>` is accepted and ignored, for old callers.)
# Prints `GENERATED_FILES=<n>` and `E2E_PROJECT=<out>/<app>` on success; exits
# non-zero when anything needed for the claim (generated files, config asset,
# pub get) is missing.
set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
APP="" OUT="" ENVNAME="e2e"
while [ $# -gt 0 ]; do
  case $1 in
    --app) APP=$2; shift 2 ;;
    --out) OUT=$2; shift 2 ;;
    --env) ENVNAME=$2; shift 2 ;;
    --bazel-target) shift 2 ;;
    *) echo "unknown argument $1" >&2; exit 2 ;;
  esac
done
[ -n "$APP" ] && [ -n "$OUT" ] || { echo "usage: --app <dir> --out <dir>" >&2; exit 2; }
[ -f "$REPO/$APP/pubspec.yaml" ] || { echo "no $APP/pubspec.yaml" >&2; exit 2; }
[ -f "$REPO/tool/bazel/config/$ENVNAME.json" ] || { echo "no config for env $ENVNAME" >&2; exit 2; }
[ ! -e "$OUT" ] || [ -z "$(ls -A "$OUT")" ] || { echo "$OUT is not empty" >&2; exit 2; }
mkdir -p "$OUT"
OUT="$(cd "$OUT" && pwd)"

NAME="$(basename "$APP")"

cd "$REPO"

echo "==> copying the repo's own files to $OUT"
# Git's list: tracked plus untracked-not-ignored, so no build output comes
# along. The generated code is committed (ADR-0019), so it is in the list.
git ls-files -z --cached --others --exclude-standard \
  | grep -zv '^documents/' \
  | (cd "$REPO" && rsync -a --from0 --files-from=- "$REPO/" "$OUT/")
count="$(cd "$OUT" && find app feature utility -type f \( -name '*.g.dart' -o -name '*.freezed.dart' \
  -o -path '*/lib/src/di/*.config.dart' -o -path '*/lib/src/l10n/*_l10n*.dart' \) | wc -l | tr -d ' ')"
[ "$count" -gt 0 ] || { echo "no generated file in the copy: run tool/gen.sh --all" >&2; exit 1; }
echo "GENERATED_FILES=$count"

echo "==> bundling the $ENVNAME config as assets/app_config.json"
mkdir -p "$OUT/$APP/assets"
cp "$REPO/tool/bazel/config/$ENVNAME.json" "$OUT/$APP/assets/app_config.json"
/usr/bin/python3 -I - "$OUT/$APP/pubspec.yaml" <<'PY'
import sys
path = sys.argv[1]
text = open(path).read()
if "assets/app_config.json" in text:
    sys.exit(0)  # already declared by the pubspec (T-0042): a second `assets:` key is a YAML duplicate
marker = "flutter:\n  uses-material-design: true\n"
if marker not in text:
    sys.exit("pubspec has no 'flutter: uses-material-design' block to extend")
text = text.replace(marker, marker + "  assets:\n    - assets/app_config.json\n", 1)
open(path, "w").write(text)
PY

cd "$OUT/$APP"
echo "==> flutter create --platforms=ios (adds the Xcode project; keeps existing files)"
fvm flutter create --platforms=ios --project-name "$NAME" --org com.emiliev --no-pub . >/dev/null
echo "==> flutter pub get"
cd "$OUT"
fvm flutter pub get >/dev/null

PBX="$OUT/$APP/ios/Runner.xcodeproj/project.pbxproj"
[ -f "$PBX" ] || { echo "no Xcode project" >&2; exit 1; }
# T-0062-AC1 (P-109): `flutter create --org com.emiliev` names the app
# a camel-cased id (capital C, from the project name), but Q-004 and the
# Bazel build use com.emiliev.miniclient. Rewrite every configuration (Debug,
# Release, Profile, and the RunnerTests ones, which become ...miniclient.RunnerTests).
sed -i '' 's/com\.emiliev\.mini[C]lient/com.emiliev.miniclient/g' "$PBX"
! grep -q 'com\.emiliev\.mini[C]lient' "$PBX" || { echo "bundle id rewrite failed" >&2; exit 1; }
[ "$(grep -c 'PRODUCT_BUNDLE_IDENTIFIER = com\.emiliev\.miniclient' "$PBX")" -ge 3 ] ||
  { echo "expected com.emiliev.miniclient in every Runner configuration" >&2; exit 1; }
[ -f "$OUT/$APP/assets/app_config.json" ] || { echo "no config asset" >&2; exit 1; }
echo "E2E_PROJECT=$OUT/$APP"
