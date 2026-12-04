#!/bin/bash
# tool/test/rules_fork_monorepo_test.sh: tests for tool/rules_fork.sh on the monorepo layout (T-0090,
# plan 06 M1). A fake upstream repository holds the module under a subdirectory (`rules_x/`), the way
# Mivr/ai_rules_dart holds rules_dart/ and rules_flutter/. The consumer pins it in both forms:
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

# Release-style archive of the module only, under a version prefix (as rules_dart-v0.36.0.tar.gz).
ARCHIVE="$TMP/x-0.1.0.tar.gz"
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
        echo "    commit = \"$PIN\","
        echo "    remote = \"file://$UP\","
        echo '    strip_prefix = "rules_x",'
        ;;
      A|A-nocomment)
        echo 'archive_override('
        echo '    module_name = "ai_rules_dart",'
        [[ "$form" == A ]] && echo "    # rules_fork: remote=file://$UP commit=$PIN subdir=rules_x"
        echo "    urls = [\"file://$ARCHIVE\"],"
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
