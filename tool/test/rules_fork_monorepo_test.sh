#!/bin/bash
# tool/test/rules_fork_monorepo_test.sh: tests for tool/rules_fork.sh on the monorepo layout (T-0090,
# plan 06 M1). A fake upstream repository holds the module under a subdirectory (`rules_x/`), the way
# SimpleSoftwareOrg/ai_rules_dart (formerly Mivr/) holds rules_dart/ and rules_flutter/. The consumer pins it in both forms:
#   G: git_override(commit, remote, strip_prefix = "rules_x")
#   A: archive_override(urls = [file://<tarball>], integrity, strip_prefix = "x-0.1.0") plus the
#      `# rules_fork: remote=… commit=… subdir=rules_x` comment
# Fully local (file:// remotes, a local tarball); one real Bazel build per form, in a throwaway
# workspace and output base, proves Bazel applies the module-relative patches after strip_prefix.
#   tool/test/rules_fork_monorepo_test.sh
set -uo pipefail
REPO="$(git -C "$(dirname "${BASH_SOURCE[0]}")" rev-parse --show-toplevel)"
TOOL="$REPO/tool/rules_fork.sh"
BAZEL="$REPO/tool/bazelw"
TMP="$(mktemp -d)"
WS="$TMP/ws"
OB="$TMP/ob"
cleanup() {
  [[ -d "$WS" ]] && (cd "$WS" && "$BAZEL" --output_base="$OB" shutdown >/dev/null 2>&1)
  rm -rf "$TMP"
}
trap cleanup EXIT

pass=0; fail=0
ok()  { echo "PASS $1"; pass=$((pass+1)); }
bad() { echo "FAIL $1${2:+: $2}"; fail=$((fail+1)); }
git_() { git -c user.name=t -c user.email=t@localhost "$@"; }

# Fake monorepo: the module lives in rules_x/; a file outside it exists too.
UP="$TMP/upstream"
mkdir -p "$UP/rules_x" && cd "$UP" && git init -q -b main
printf 'module(name = "ai_rules_dart", version = "0.0.1")\n' > rules_x/MODULE.bazel
printf 'exports_files(["data.txt"])\n' > rules_x/BUILD.bazel
printf 'line one\nline two\nline three\n' > rules_x/data.txt
printf 'top-level readme\n' > README.md
git_ add -A && git_ commit -qm "upstream" && PIN="$(git rev-parse HEAD)"
git_ tag -a x-v0.1.0 -m "release 0.1.0"

# Release-style archive of the module only, under a version prefix (as rules_dart-v0.36.0.tar.gz),
# at a release-download path, so check can read the tag from the url.
mkdir -p "$TMP/releases/download/x-v0.1.0"
ARCHIVE="$TMP/releases/download/x-v0.1.0/x-v0.1.0.tar.gz"
git -C "$UP" archive --format=tar.gz --prefix=x-0.1.0/ -o "$ARCHIVE" "$PIN:rules_x"
INTEGRITY="sha256-$(openssl dgst -sha256 -binary "$ARCHIVE" | base64)"

mkdir -p "$WS/third_party/rules_patches/ai_rules_dart" "$WS/third_party/rules_patches/ai_rules_flutter"
cp "$REPO/.bazelversion" "$WS/.bazelversion"
cp "$REPO/third_party/rules_patches/ai_rules_dart/BUILD.bazel" "$WS/third_party/rules_patches/ai_rules_dart/"
echo "try-import %workspace%/.bazelrc.user" > "$WS/.bazelrc"
cat > "$WS/BUILD.bazel" <<'EOF'
genrule(
    name = "out",
    srcs = ["@ai_rules_dart//:data.txt"],
    outs = ["out.txt"],
    cmd = "cp $< $@",
)
EOF
QDIR="$WS/third_party/rules_patches/ai_rules_dart"

patch_lines() { local p; for p in "$@"; do echo "        \"//third_party/rules_patches/ai_rules_dart:$p\","; done; }
write_module() {  # form (G|A|A-nocomment), patch names...
  local form="$1"; shift
  {
    echo 'module(name = "consumer")'
    echo 'bazel_dep(name = "ai_rules_dart", version = "0.0.1")'
    case "$form" in
      G)
        echo 'git_override('
        echo '    module_name = "ai_rules_dart",'
        echo "    commit = \"${M_COMMIT:-$PIN}\","
        echo "    remote = \"${M_REMOTE:-file://$UP}\","
        echo "    strip_prefix = \"${M_SUBDIR:-rules_x}\","
        ;;
      A|A-nocomment)
        echo 'archive_override('
        echo '    module_name = "ai_rules_dart",'
        [[ "$form" == A ]] && echo "    # rules_fork: remote=${M_REMOTE:-file://$UP} commit=${M_COMMIT:-$PIN} subdir=${M_SUBDIR:-rules_x}"
        echo "    urls = [\"${M_URL:-file://$ARCHIVE}\"],"
        echo "    integrity = \"$INTEGRITY\","
        echo '    strip_prefix = "x-0.1.0",'
        ;;
    esac
    echo '    patch_strip = 1,'
    echo '    patches = ['
    patch_lines "$@"
    echo '    ],'
    echo ')'
  } > "$WS/MODULE.bazel"
}
export MC_REPO_ROOT="$WS" MC_FORK_DIR="$TMP/forks" MC_PIN_CACHE="$TMP/pins"
FORK="$TMP/forks/ai_rules_dart"
bz() { (cd "$WS" && "$BAZEL" --output_base="$OB" "$@" --lockfile_mode=off 2>&1); }
clear_queue() { rm -f "$QDIR"/[0-9][0-9][0-9][0-9]-*.patch; }

for F in G A; do
  clear_queue; rm -rf "$FORK" "$WS/.bazelrc.user"
  write_module "$F"

  # ---- AC2: check passes with an empty queue, in either form
  out="$("$TOOL" check ai_rules_dart 2>&1)"; r=$?
  if [[ $r -eq 0 && "$out" == *"queue empty, OK"* ]]; then ok "T-0090-AC2_${F}_check_passes_with_empty_queue"
  else bad "T-0090-AC2_${F}_check_passes_with_empty_queue" "r=$r $out"; fi

  # status names the form and the module subdir, and the (empty) queue matches
  st="$("$TOOL" status 2>&1)"; r=$?
  want_form="git_override"; [[ $F == A ]] && want_form="archive_override"
  if [[ $r -eq 0 && "$st" == *"form: $want_form"* && "$st" == *"module subdir 'rules_x'"* && "$st" == *"match the queue"* ]]; then
    ok "T-0090-AC2_${F}_status_reports_form_and_subdir"
  else bad "T-0090-AC2_${F}_status_reports_form_and_subdir" "r=$r $st"; fi

  # ---- AC3: checkout puts the override on <fork>/rules_x; a fork commit in the subdir exports as
  # a module-relative patch that check accepts strictly
  out="$("$TOOL" checkout ai_rules_dart 2>&1)"; r=$?
  want="common --override_module=ai_rules_dart=$(cd "$FORK" 2>/dev/null && pwd -P)/rules_x"
  if [[ $r -eq 0 ]] && grep -qxF "$want" "$WS/.bazelrc.user"; then ok "T-0090-AC3_${F}_checkout_overrides_module_subdir"
  else bad "T-0090-AC3_${F}_checkout_overrides_module_subdir" "r=$r $out $(cat "$WS/.bazelrc.user" 2>/dev/null)"; fi
  (cd "$FORK" && printf 'line one\nline TWO\nline three\n' > rules_x/data.txt && git_ commit -qam "Change line two")
  out="$("$TOOL" export ai_rules_dart 2>&1)"; r=$?
  P="$QDIR/0001-Change-line-two.patch"
  if [[ $r -eq 0 && -f "$P" ]] && grep -q '^diff --git a/data.txt b/data.txt$' "$P" && ! grep -q 'rules_x/' "$P"; then
    ok "T-0090-AC3_${F}_export_writes_module_relative_patch"
  else bad "T-0090-AC3_${F}_export_writes_module_relative_patch" "r=$r $out"; fi
  if [[ "$out" == *"MODULE.bazel $want_form(ai_rules_dart) must list"* ]]; then ok "T-0090-AC3_${F}_export_hint_names_the_override_form"
  else bad "T-0090-AC3_${F}_export_hint_names_the_override_form" "$out"; fi
  write_module "$F" 0001-Change-line-two.patch
  out="$("$TOOL" check ai_rules_dart 2>&1)"; r=$?
  if [[ $r -eq 0 && "$out" == *"1 patch(es) apply strictly"* ]]; then ok "T-0090-AC3_${F}_check_accepts_exported_patch"
  else bad "T-0090-AC3_${F}_check_accepts_exported_patch" "r=$r $out"; fi
  # A fresh checkout replays the queue into the subdir.
  rm -rf "$FORK"
  out="$("$TOOL" checkout ai_rules_dart 2>&1)"; r=$?
  if [[ $r -eq 0 && "$(cat "$FORK/rules_x/data.txt" 2>/dev/null)" == $'line one\nline TWO\nline three' ]]; then
    ok "T-0090-AC3_${F}_checkout_replays_queue_into_subdir"
  else bad "T-0090-AC3_${F}_checkout_replays_queue_into_subdir" "r=$r $out"; fi

  # ---- AC2: Bazel applies the module-relative patch after strip_prefix (patches only, no override)
  rm -f "$WS/.bazelrc.user"
  out="$(bz build //:out)"; r=$?
  if [[ $r -eq 0 && "$(cat "$WS/bazel-bin/out.txt" 2>/dev/null)" == *"line TWO"* ]]; then
    ok "T-0090-AC2_${F}_bazel_applies_patch_after_strip_prefix"
  else bad "T-0090-AC2_${F}_bazel_applies_patch_after_strip_prefix" "r=$r"; echo "$out" | tail -5; fi

  # ---- AC3: export refuses a fork change outside the module subdir, naming the file; queue kept
  (cd "$FORK" && printf 'more\n' >> README.md && git_ commit -qam "Touch top-level readme")
  out="$("$TOOL" export ai_rules_dart 2>&1)"; r=$?
  if [[ $r -ne 0 && "$out" == *"README.md"* && "$out" == *"outside the module subdir"* && -f "$P" ]]; then
    ok "T-0090-AC3_${F}_export_refuses_change_outside_subdir"
  else bad "T-0090-AC3_${F}_export_refuses_change_outside_subdir" "r=$r $out"; fi

  # ---- AC2: a queued patch that does not apply fails check, naming it
  sed 's/^ line three$/ line THREE/' "$P" > "$P.tmp" && mv "$P.tmp" "$P"
  out="$("$TOOL" check ai_rules_dart 2>&1)"; r=$?
  if [[ $r -ne 0 && "$out" == *"0001-Change-line-two.patch"* ]]; then ok "T-0090-AC2_${F}_check_rejects_bad_patch_naming_it"
  else bad "T-0090-AC2_${F}_check_rejects_bad_patch_naming_it" "r=$r $out"; fi
done

# ---- Review fixes (T-0090 fix round) -----------------------------------------------------------
# A good one-patch queue on the pin, from a fresh fork (G form), for the cases below.
good_queue() {
  clear_queue; rm -rf "$FORK" "$WS/.bazelrc.user"; write_module G
  "$TOOL" checkout ai_rules_dart >/dev/null 2>&1
  (cd "$FORK" && printf 'line one\nline TWO\nline three\n' > rules_x/data.txt && git_ commit -qam "Change line two")
  "$TOOL" export ai_rules_dart >/dev/null 2>&1
  rm -rf "$FORK"
}

# (1) AC2: a pin cache first cloned from another remote is repointed: check fetches from the
# remote MODULE.bazel names now (the ai_rules_flutter -> ai_rules_dart move of T-0091).
OTHER="$TMP/other-upstream"
mkdir -p "$OTHER" && (cd "$OTHER" && git init -q -b main && printf 'x\n' > x.txt && git_ add -A && git_ commit -qm other)
good_queue
rm -rf "$TMP/pins"; mkdir -p "$TMP/pins"
git clone --quiet --no-checkout "file://$OTHER" "$TMP/pins/ai_rules_dart"
write_module G 0001-Change-line-two.patch
out="$("$TOOL" check ai_rules_dart 2>&1)"; r=$?
origin_now="$(git -C "$TMP/pins/ai_rules_dart" remote get-url origin)"
if [[ $r -eq 0 && "$out" == *"1 patch(es) apply strictly"* && "$origin_now" == "file://$UP" ]]; then
  ok T-0090-AC2_check_repoints_stale_pin_cache_to_new_remote
else bad T-0090-AC2_check_repoints_stale_pin_cache_to_new_remote "r=$r origin=$origin_now $out"; fi

# (2) AC2: archive_override with a bumped url and a stale comment fails, naming the tag and both
# commits; with the comment updated it passes. Queue non-empty and empty.
(cd "$UP" && printf 'next\n' >> rules_x/BUILD.bazel && git_ commit -qam "next release" && git_ tag -a x-v0.2.0 -m "0.2.0")
PIN2="$(git -C "$UP" rev-parse HEAD)"
mkdir -p "$TMP/releases/download/x-v0.2.0"
git -C "$UP" archive --format=tar.gz --prefix=x-0.2.0/ -o "$TMP/releases/download/x-v0.2.0/x-v0.2.0.tar.gz" "$PIN2:rules_x"
URL2="file://$TMP/releases/download/x-v0.2.0/x-v0.2.0.tar.gz"
M_URL="$URL2" write_module A 0001-Change-line-two.patch      # comment still says commit=$PIN
out="$("$TOOL" check ai_rules_dart 2>&1)"; r=$?
if [[ $r -ne 0 && "$out" == *"x-v0.2.0"* && "$out" == *"$PIN2"* && "$out" == *"$PIN"* ]]; then
  ok T-0090-AC2_archive_bumped_url_with_stale_comment_fails_naming_both
else bad T-0090-AC2_archive_bumped_url_with_stale_comment_fails_naming_both "r=$r $out"; fi
M_URL="$URL2" M_COMMIT="$PIN2" write_module A 0001-Change-line-two.patch
out="$("$TOOL" check ai_rules_dart 2>&1)"; r=$?
if [[ $r -eq 0 && "$out" == *"1 patch(es) apply strictly on pin ${PIN2:0:12}"* ]]; then
  ok T-0090-AC2_archive_url_tag_matching_comment_passes
else bad T-0090-AC2_archive_url_tag_matching_comment_passes "r=$r $out"; fi
clear_queue
M_URL="$URL2" write_module A                                 # empty queue, stale comment, tag cached
out="$("$TOOL" check ai_rules_dart 2>&1)"; r=$?
if [[ $r -ne 0 && "$out" == *"x-v0.2.0"* && "$out" == *"$PIN2"* ]]; then
  ok T-0090-AC2_empty_queue_check_catches_stale_comment_offline
else bad T-0090-AC2_empty_queue_check_catches_stale_comment_offline "r=$r $out"; fi
# An archive url with no release tag in it is refused (nothing ties it to the comment).
M_URL="file://$TMP/x.tar.gz" write_module A
out="$("$TOOL" check ai_rules_dart 2>&1)"; r=$?
if [[ $r -ne 0 && "$out" == *"releases/download/<tag>"* ]]; then ok T-0090-AC2_archive_url_without_tag_is_refused
else bad T-0090-AC2_archive_url_without_tag_is_refused "r=$r $out"; fi

# (5) AC2: an empty-queue check says what it proved, and fails offline on a missing subdir.
write_module A
# The cache has the commit; drop the tag (git auto-followed it with the x-v0.2.0 fetch above).
git -C "$TMP/pins/ai_rules_dart" tag -d x-v0.1.0 >/dev/null 2>&1 || true
out="$("$TOOL" check ai_rules_dart 2>&1)"; r=$?
if [[ $r -eq 0 && "$out" == *"queue empty, OK"* && "$out" == *"url tag x-v0.1.0 not verified: not in the local clone"* ]]; then
  ok T-0090-AC2_empty_queue_check_says_tag_not_verified_offline
else bad T-0090-AC2_empty_queue_check_says_tag_not_verified_offline "r=$r $out"; fi
git -C "$TMP/pins/ai_rules_dart" fetch --quiet "file://$UP" "refs/tags/x-v0.1.0:refs/tags/x-v0.1.0"
out="$("$TOOL" check ai_rules_dart 2>&1)"; r=$?
if [[ $r -eq 0 && "$out" == *"queue empty, OK"* && "$out" == *"present locally"* && "$out" == *"url tag x-v0.1.0 is the commit"* ]]; then
  ok T-0090-AC2_empty_queue_check_verifies_pin_in_local_clone
else bad T-0090-AC2_empty_queue_check_verifies_pin_in_local_clone "r=$r $out"; fi
M_SUBDIR=rules_nope write_module G
out="$("$TOOL" check ai_rules_dart 2>&1)"; r=$?
if [[ $r -ne 0 && "$out" == *"rules_nope"* ]]; then ok T-0090-AC2_empty_queue_check_fails_on_missing_subdir
else bad T-0090-AC2_empty_queue_check_fails_on_missing_subdir "r=$r $out"; fi
rm -rf "$TMP/pins" "$FORK"
write_module G
out="$("$TOOL" check ai_rules_dart 2>&1)"; r=$?
if [[ $r -eq 0 && "$out" == *"not verified: no local clone"* && ! -d "$TMP/pins/ai_rules_dart" ]]; then
  ok T-0090-AC2_empty_queue_check_says_not_verified_and_never_fetches
else bad T-0090-AC2_empty_queue_check_says_not_verified_and_never_fetches "r=$r $out"; fi

# (3) AC3: a fork commit that moves a file from outside the subdir into it is refused.
good_queue; "$TOOL" checkout ai_rules_dart >/dev/null 2>&1
(cd "$FORK" && git_ mv README.md rules_x/README.md && git_ commit -qm "Move readme in")
out="$("$TOOL" export ai_rules_dart 2>&1)"; r=$?
if [[ $r -ne 0 && "$out" == *"outside the module subdir"* && "$out" == *"README.md"* ]]; then
  ok T-0090-AC3_export_refuses_move_from_outside_into_subdir
else bad T-0090-AC3_export_refuses_move_from_outside_into_subdir "r=$r $out"; fi

# (4) AC3: a non-ASCII file name inside the subdir exports, and check accepts the patch.
good_queue; "$TOOL" checkout ai_rules_dart >/dev/null 2>&1
(cd "$FORK" && printf 'hi\n' > "rules_x/naïve ünïcode.txt" && git_ add -A && git_ commit -qm "Add unicode file")
out="$("$TOOL" export ai_rules_dart 2>&1)"; r=$?
write_module G 0001-Change-line-two.patch 0002-Add-unicode-file.patch
out2="$("$TOOL" check ai_rules_dart 2>&1)"; r2=$?
if [[ $r -eq 0 && -f "$QDIR/0002-Add-unicode-file.patch" && $r2 -eq 0 && "$out2" == *"2 patch(es) apply strictly"* ]]; then
  ok T-0090-AC3_export_accepts_non_ascii_name_in_subdir
else bad T-0090-AC3_export_accepts_non_ascii_name_in_subdir "r=$r r2=$r2 $out $out2"; fi

# (6, 7) AC2/AC3: a subdir with a space and a regex metacharacter. checkout and check keep it one
# argument; export treats it as a fixed string (a sibling `rAx y/` would match the regex `^r.x y/`).
UPS="$TMP/upstream-space"
mkdir -p "$UPS/r.x y" "$UPS/rAx y" && cd "$UPS" && git init -q -b main
printf 'module(name = "ai_rules_dart", version = "0.0.1")\n' > "r.x y/MODULE.bazel"
printf 'line one\nline two\nline three\n' > "r.x y/data.txt"
printf 'sibling\n' > "rAx y/s.txt"
git_ add -A && git_ commit -qm "upstream with spaces"; PINS="$(git rev-parse HEAD)"
cd "$REPO"
clear_queue; rm -rf "$FORK" "$WS/.bazelrc.user" "$TMP/pins"
M_REMOTE="file://$UPS" M_COMMIT="$PINS" M_SUBDIR="r.x y" write_module G
out="$("$TOOL" checkout ai_rules_dart 2>&1)"; r=$?
(cd "$FORK" && printf 'line one\nline TWO\nline three\n' > "r.x y/data.txt" && git_ commit -qam "Change line two")
out1="$("$TOOL" export ai_rules_dart 2>&1)"; r1=$?
M_REMOTE="file://$UPS" M_COMMIT="$PINS" M_SUBDIR="r.x y" write_module G 0001-Change-line-two.patch
out2="$("$TOOL" check ai_rules_dart 2>&1)"; r2=$?
rm -rf "$FORK"
out3="$("$TOOL" checkout ai_rules_dart 2>&1)"; r3=$?
if [[ $r -eq 0 && $r1 -eq 0 && $r2 -eq 0 && "$out2" == *"1 patch(es) apply strictly"* && $r3 -eq 0 \
      && "$(cat "$FORK/r.x y/data.txt" 2>/dev/null)" == *"line TWO"* ]]; then
  ok T-0090-AC2_subdir_with_space_checkout_and_check
else bad T-0090-AC2_subdir_with_space_checkout_and_check "r=$r r1=$r1 r2=$r2 r3=$r3 $out $out1 $out2 $out3"; fi
(cd "$FORK" && printf 'more\n' >> "rAx y/s.txt" && git_ commit -qam "Touch sibling")
out="$("$TOOL" export ai_rules_dart 2>&1)"; r=$?
if [[ $r -ne 0 && "$out" == *"rAx y/s.txt"* ]]; then ok T-0090-AC3_export_subdir_prefix_is_a_fixed_string
else bad T-0090-AC3_export_subdir_prefix_is_a_fixed_string "r=$r $out"; fi
clear_queue; rm -rf "$FORK" "$WS/.bazelrc.user"

# ---- AC2: an archive_override without the rules_fork comment fails, saying what to add
clear_queue
write_module A-nocomment
out="$("$TOOL" check ai_rules_dart 2>&1)"; r=$?
if [[ $r -ne 0 && "$out" == *"# rules_fork: remote="* ]]; then ok T-0090-AC2_archive_override_without_comment_fails_with_format
else bad T-0090-AC2_archive_override_without_comment_fails_with_format "r=$r $out"; fi

# ---- AC2: a subdir that does not exist at the pin fails check, naming it
write_module G 0001-x.patch
sed -i '' 's/strip_prefix = "rules_x"/strip_prefix = "rules_y"/' "$WS/MODULE.bazel" 2>/dev/null \
  || sed -i 's/strip_prefix = "rules_x"/strip_prefix = "rules_y"/' "$WS/MODULE.bazel"
printf 'x' > "$QDIR/0001-x.patch"
out="$("$TOOL" check ai_rules_dart 2>&1)"; r=$?
if [[ $r -ne 0 && "$out" == *"rules_y"* ]]; then ok T-0090-AC2_missing_subdir_fails_naming_it
else bad T-0090-AC2_missing_subdir_fails_naming_it "r=$r $out"; fi

echo "rules_fork_monorepo_test: $pass passed, $fail failed"
[[ $fail -eq 0 ]]
