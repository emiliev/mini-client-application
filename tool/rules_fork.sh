#!/bin/bash
# tool/rules_fork.sh: patch-queue tooling for the rules forks (plan 03 KD2, T-0024).
#
#   tool/rules_fork.sh checkout <repo>        clone the pinned commit into a fork dir, re-apply the
#                                             queued patches as commits, write .bazelrc.user
#   tool/rules_fork.sh export [--force] <repo>  turn the fork's commits (pin..HEAD) into numbered patches
#   tool/rules_fork.sh status                 pin, queue, fork dir and override per repo
#   tool/rules_fork.sh check [<repo>]         verify every queued patch applies strictly on the pin
#                                             (git am, no fuzz). Run before merging any queue change.
#
# <repo> is ai_rules_dart or ai_rules_flutter. The pin is read from that module's override in
# MODULE.bazel, in either form (T-0090, plan 06 M1):
#   git_override(module_name, commit, remote, strip_prefix?)   the module is <strip_prefix>/ of the
#                                                               repository at <commit>, or its root
#   archive_override(module_name, urls, integrity, strip_prefix) plus one structured comment inside
#     the block, because an archive names no repository:
#       # rules_fork: remote=<git url> commit=<40-hex sha> subdir=<module dir in that repo>
#     (subdir is optional; without it the module is the repository root)
# Fork dirs live outside the repo (a Bazel package inside it would be picked up by //...):
# $MC_FORK_DIR, default ~/.cache/mc-bazel/forks/<worktree>-<hash>/<repo>. A fork dir is the whole
# repository; with a subdir, the override and the patches point at <fork>/<subdir>.
# Patches are `git format-patch` files in third_party/rules_patches/<repo>/ (patch_strip = 1),
# with paths relative to the module directory: Bazel applies them after strip_prefix.
# Export refuses: binary changes in any commit, merge commits, an unfinished `git am`/rebase,
# a fork HEAD that is not on branch `fork`, and (without --force) fewer patches than the queue has.
# The final MODULE.bazel must list the exported files in `patches`.
set -euo pipefail

REPO_ROOT="${MC_REPO_ROOT:-$(git -C "$(dirname "${BASH_SOURCE[0]}")" rev-parse --show-toplevel)}"
MODULE="$REPO_ROOT/MODULE.bazel"
RC_USER="$REPO_ROOT/.bazelrc.user"
QUEUE_ROOT="$REPO_ROOT/third_party/rules_patches"
BEGIN="# >>> rules_fork.sh"
END="# <<< rules_fork.sh"

die() { echo "rules_fork: $*" >&2; exit 1; }

check_repo() {
  case "${1:-}" in
    ai_rules_dart|ai_rules_flutter) ;;
    *) die "unknown repo '${1:-}' (want ai_rules_dart or ai_rules_flutter)" ;;
  esac
}

# override_block <repo>: the git_override(...) or archive_override(...) block of that module, first
# line included. Blocks start at column 0 and end at a line that starts with `)`.
override_block() {
  awk -v mod="$1" '
    /^(git_override|archive_override)\(/ { inb = 1; buf = ""; found = 0 }
    inb { buf = buf $0 "\n"; if ($0 ~ "module_name *= *\"" mod "\"") found = 1 }
    inb && /^\)/ { if (found) { printf "%s", buf; exit } inb = 0 }
  ' "$MODULE"
}

# PIN_FORM, PIN_COMMIT, PIN_REMOTE, PIN_SUBDIR, PIN_STRIP for <repo>; dies on a malformed pin.
load_pin() {
  local repo="$1" block attr
  block="$(override_block "$repo")"
  [[ -n "$block" ]] || die "no git_override or archive_override for $repo in MODULE.bazel"
  # attr <key>: the string value of `key = "..."` in the block (not in a comment).
  attr() { printf '%s\n' "$block" | sed -n "s/^[[:space:]]*$1[[:space:]]*=[[:space:]]*\"\\([^\"]*\\)\".*/\\1/p" | head -1; }
  PIN_FORM="${block%%(*}"
  PIN_STRIP="$(attr strip_prefix)"
  if [[ "$PIN_FORM" == git_override ]]; then
    PIN_COMMIT="$(attr commit)"; PIN_REMOTE="$(attr remote)"; PIN_SUBDIR="$PIN_STRIP"
    [[ -n "$PIN_COMMIT" && -n "$PIN_REMOTE" ]] || die "git_override($repo) needs commit and remote in MODULE.bazel"
  else
    local meta n
    n="$(printf '%s\n' "$block" | grep -c '^[[:space:]]*# rules_fork:' || true)"
    [[ "$n" == 1 ]] || die "archive_override($repo) needs exactly one comment line inside the block:
    # rules_fork: remote=<git url> commit=<40-hex sha> subdir=<module dir>   (found $n)"
    meta="$(printf '%s\n' "$block" | sed -n 's/^[[:space:]]*# rules_fork:[[:space:]]*//p')"
    PIN_COMMIT=""; PIN_REMOTE=""; PIN_SUBDIR=""
    local kv
    for kv in $meta; do
      case "$kv" in
        remote=*) PIN_REMOTE="${kv#remote=}" ;;
        commit=*) PIN_COMMIT="${kv#commit=}" ;;
        subdir=*) PIN_SUBDIR="${kv#subdir=}" ;;
        *) die "archive_override($repo): unknown rules_fork key '$kv' (want remote=, commit=, subdir=)" ;;
      esac
    done
    [[ -n "$PIN_REMOTE" ]] || die "archive_override($repo): the rules_fork comment has no remote="
    [[ "$PIN_COMMIT" =~ ^[0-9a-f]{40}$ ]] || die "archive_override($repo): the rules_fork comment needs commit=<40-hex sha>"
  fi
  [[ "$PIN_SUBDIR" != /* && "$PIN_SUBDIR" != *..* ]] || die "$repo: module subdir '$PIN_SUBDIR' must be relative"
  PIN_SUBDIR="${PIN_SUBDIR%/}"
}

# am_dir_args: `git am` options that re-root a module-relative patch into the repository.
am_dir_args() { [[ -n "$PIN_SUBDIR" ]] && printf -- '--directory=%s\n' "$PIN_SUBDIR"; return 0; }

fork_dir() {
  if [[ -n "${MC_FORK_DIR:-}" ]]; then echo "$MC_FORK_DIR/$1"; return; fi
  local h; h="$(printf '%s' "$REPO_ROOT" | shasum | cut -c1-10)"
  echo "$HOME/.cache/mc-bazel/forks/$(basename "$REPO_ROOT")-$h/$1"
}

# Fill QUEUE with the queued patch paths (sorted; safe with spaces).
QUEUE=()
load_queue() {
  local old; old="$(shopt -p nullglob || true)"
  shopt -s nullglob
  QUEUE=("$QUEUE_ROOT/$1"/[0-9][0-9][0-9][0-9]-*.patch)
  eval "$old"
}

# Names listed in MODULE.bazel's patches for <repo>, in order (comments ignored).
listed_patches() {
  grep -v '^[[:space:]]*#' "$MODULE" | sed -n "s|.*\"//third_party/rules_patches/$1:\\([^\"]*\\)\".*|\\1|p"
}

# Rewrite only the managed block of .bazelrc.user; everything else is kept as is.
write_override() {  # repo, abs path
  local repo="$1" path="$2" others="" block
  if [[ -f "$RC_USER" ]]; then
    others="$(awk -v b="$BEGIN" -v e="$END" 'index($0,b)==1{i=1;next} index($0,e)==1{i=0;next} i' "$RC_USER" \
      | grep -E '^common --override_module=' | grep -v "override_module=${repo}=" || true)"
  fi
  block="$BEGIN (generated; git-ignored)"$'\n'"${others:+$others$'\n'}common --override_module=${repo}=${path}"$'\n'"$END"
  if [[ -f "$RC_USER" ]] && grep -qF "$BEGIN" "$RC_USER"; then
    BLK="$block" awk -v b="$BEGIN" -v e="$END" '
      index($0,b)==1 { print ENVIRON["BLK"]; skip=1; next }
      skip && index($0,e)==1 { skip=0; next }
      !skip { print }' "$RC_USER" > "$RC_USER.tmp" && mv "$RC_USER.tmp" "$RC_USER"
  else
    { [[ -f "$RC_USER" ]] && cat "$RC_USER"; echo "$block"; } > "$RC_USER.tmp" && mv "$RC_USER.tmp" "$RC_USER"
  fi
}

cmd_checkout() {
  local repo="${1:-}"; check_repo "$repo"
  local commit remote dir
  load_pin "$repo"
  commit="$PIN_COMMIT"; remote="${MC_FORK_REMOTE:-$PIN_REMOTE}"
  dir="$(fork_dir "$repo")"
  [[ ! -e "$dir" ]] || die "$dir already exists; remove it first (or run 'export' to keep its commits)"
  mkdir -p "$(dirname "$dir")"
  git clone --quiet "$remote" "$dir"
  git -C "$dir" checkout --quiet -b fork "$commit"
  if [[ -n "$PIN_SUBDIR" && ! -d "$dir/$PIN_SUBDIR" ]]; then
    die "module subdir '$PIN_SUBDIR' does not exist at $commit (fork left in $dir)"
  fi
  local p
  load_queue "$repo"
  for p in ${QUEUE[@]+"${QUEUE[@]}"}; do
    git -C "$dir" -c user.name=fork -c user.email=fork@localhost am --quiet $(am_dir_args) "$p" \
      || die "queued patch $(basename "$p") does not apply to $commit (fork left in $dir)"
  done
  dir="$(cd "$dir" && pwd -P)"
  write_override "$repo" "$dir${PIN_SUBDIR:+/$PIN_SUBDIR}"
  echo "fork: $dir (branch 'fork', pin $commit, ${#QUEUE[@]} queued patch(es) applied)"
  [[ -z "$PIN_SUBDIR" ]] || echo "module: $dir/$PIN_SUBDIR ($PIN_FORM, subdir '$PIN_SUBDIR')"
  echo "wrote $RC_USER (absolute --override_module)"
}

cmd_export() {
  local force=0
  if [[ "${1:-}" == "--force" ]]; then force=1; shift; fi
  local repo="${1:-}"; check_repo "$repo"
  local commit dir
  load_pin "$repo"
  commit="$PIN_COMMIT"; dir="$(fork_dir "$repo")"
  [[ -d "$dir/.git" ]] || die "no fork checkout at $dir (run: tool/rules_fork.sh checkout $repo)"
  local g
  for g in rebase-apply rebase-merge; do
    [[ ! -e "$(git -C "$dir" rev-parse --path-format=absolute --git-path "$g")" ]] \
      || die "unfinished git am/rebase in $dir ($g exists); finish or abort it first"
  done
  [[ "$(git -C "$dir" symbolic-ref --short -q HEAD || true)" == "fork" ]] \
    || die "fork HEAD is not on branch 'fork' ($dir)"
  [[ -z "$(git -C "$dir" status --porcelain)" ]] || die "fork has uncommitted changes; commit them first ($dir)"
  git -C "$dir" cat-file -e "$commit^{commit}" 2>/dev/null || die "pin $commit not in fork"
  git -C "$dir" merge-base --is-ancestor "$commit" HEAD || die "fork HEAD is not based on pin $commit"
  local merges
  merges="$(git -C "$dir" rev-list --merges "$commit..HEAD")"
  [[ -z "$merges" ]] || die "fork has merge commits (format-patch would drop them); rebase them away:
$merges"
  # Per commit, so a binary added and removed again is still caught.
  local bin
  bin="$(git -C "$dir" log --numstat --format= "$commit..HEAD" | awk -F'\t' '$1 == "-" && $2 == "-" { print $3 }' | sort -u)"
  if [[ -n "$bin" ]]; then
    echo "rules_fork: refusing to export, binary change(s) cannot go in a text patch queue:" >&2
    echo "$bin" | sed 's/^/  /' >&2
    exit 1
  fi
  # With a module subdir, a patch is relative to it (format-patch --relative), so a change outside
  # it could not be expressed and would be dropped silently: refuse it, naming the files.
  local rel=()
  if [[ -n "$PIN_SUBDIR" ]]; then
    local outside
    outside="$(git -C "$dir" log --name-only --format= "$commit..HEAD" | grep -v -e '^$' -e "^$PIN_SUBDIR/" | sort -u || true)"
    if [[ -n "$outside" ]]; then
      echo "rules_fork: refusing to export, change(s) outside the module subdir '$PIN_SUBDIR/':" >&2
      echo "$outside" | sed 's/^/  /' >&2
      exit 1
    fi
    rel=("--relative=$PIN_SUBDIR")
  fi
  local count
  count="$(git -C "$dir" rev-list --count "$commit..HEAD")"
  load_queue "$repo"
  if [[ $force == 0 && "$count" -lt "${#QUEUE[@]}" ]]; then
    die "fork has $count commit(s) but the queue holds ${#QUEUE[@]} patch(es); exporting would drop some. Re-run checkout, or pass --force"
  fi
  local out; out="$(mktemp -d)"
  trap 'rm -rf "${out:-}"' EXIT
  git -C "$dir" format-patch --quiet --no-signature --zero-commit --no-stat --no-binary ${rel[@]+"${rel[@]}"} -o "$out" "$commit..HEAD"
  if grep -lE '^Binary files |^GIT binary patch' "$out"/*.patch >/dev/null 2>&1; then
    die "export produced a binary hunk; refusing"
  fi
  mkdir -p "$QUEUE_ROOT/$repo"
  rm -f "$QUEUE_ROOT/$repo"/[0-9][0-9][0-9][0-9]-*.patch
  local n=0 f
  for f in "$out"/*.patch; do [[ -e "$f" ]] || continue; cp "$f" "$QUEUE_ROOT/$repo/"; n=$((n+1)); done
  echo "exported $n patch(es) to third_party/rules_patches/$repo/"
  echo "MODULE.bazel git_override($repo) must list, with patch_strip = 1:"
  echo "    patches = ["
  load_queue "$repo"
  for f in ${QUEUE[@]+"${QUEUE[@]}"}; do echo "        \"//third_party/rules_patches/$repo:$(basename "$f")\","; done
  echo "    ],"
}

# check: every queued patch must apply strictly (git am: context must match, no fuzz) on the pin.
# Bazel's own patcher is lenient and can silently drop a stale hunk (F-0022), so run this before
# merging any queue change. Uses the fork dir or the pin cache when it has the pin; else fetches.
cmd_check_one() {
  local repo="$1" commit remote src work p n=0
  load_pin "$repo"
  commit="$PIN_COMMIT"; remote="${MC_FORK_REMOTE:-$PIN_REMOTE}"
  load_queue "$repo"
  if [[ ${#QUEUE[@]} -eq 0 ]]; then echo "check $repo: queue empty, OK"; return 0; fi
  src="$(fork_dir "$repo")"
  if ! git -C "$src" cat-file -e "$commit^{commit}" 2>/dev/null; then
    src="${MC_PIN_CACHE:-$HOME/.cache/mc-bazel/pins}/$repo"
    if [[ ! -d "$src/.git" ]]; then mkdir -p "$(dirname "$src")"; git clone --quiet --no-checkout "$remote" "$src"; fi
    git -C "$src" cat-file -e "$commit^{commit}" 2>/dev/null || git -C "$src" fetch --quiet origin "$commit" \
      || die "cannot fetch pin $commit for $repo"
  fi
  work="$(mktemp -d)"
  git clone --quiet --shared --no-checkout "$src" "$work/w"
  git -C "$work/w" checkout --quiet -b check "$commit"
  if [[ -n "$PIN_SUBDIR" && ! -d "$work/w/$PIN_SUBDIR" ]]; then
    echo "rules_fork: module subdir '$PIN_SUBDIR' does not exist at pin ${commit:0:12} ($repo)" >&2
    rm -rf "$work"; return 1
  fi
  for p in "${QUEUE[@]}"; do
    if ! git -C "$work/w" -c user.name=check -c user.email=check@localhost am --quiet $(am_dir_args) "$p" >"$work/log" 2>&1; then
      echo "rules_fork: patch $(basename "$p") does not apply strictly on pin ${commit:0:12} ($repo):" >&2
      sed 's/^/  /' "$work/log" >&2
      rm -rf "$work"; return 1
    fi
    n=$((n+1))
  done
  rm -rf "$work"
  echo "check $repo: $n patch(es) apply strictly on pin ${commit:0:12}"
}

cmd_check() {
  local repos=(ai_rules_dart ai_rules_flutter) r rc=0
  if [[ -n "${1:-}" ]]; then check_repo "$1"; repos=("$1"); fi
  for r in "${repos[@]}"; do cmd_check_one "$r" || rc=1; done
  return $rc
}

cmd_status() {
  local repo rc=0
  for repo in ai_rules_dart ai_rules_flutter; do
    local commit dir f queued listed
    # A module without an override is reported with an empty pin, as before T-0090; the queue
    # comparison still runs. A malformed override still fails (load_pin dies naming it).
    if [[ -n "$(override_block "$repo")" ]]; then
      load_pin "$repo"
    else
      PIN_FORM=git_override; PIN_COMMIT=""; PIN_REMOTE=""; PIN_SUBDIR=""; PIN_STRIP=""
    fi
    commit="$PIN_COMMIT"; dir="$(fork_dir "$repo")"
    load_queue "$repo"
    queued=""
    for f in ${QUEUE[@]+"${QUEUE[@]}"}; do queued="$queued$(basename "$f")"$'\n'; done
    listed="$(listed_patches "$repo")"$'\n'
    [[ "$listed" == $'\n' ]] && listed=""
    echo "$repo: pin ${commit:0:12}, queue ${#QUEUE[@]} patch(es)"
    # Printed only for the new layouts, so a plain git_override reports exactly what it did before.
    if [[ "$PIN_FORM" != git_override || -n "$PIN_SUBDIR" ]]; then
      echo "  form: $PIN_FORM, remote $PIN_REMOTE, module subdir '${PIN_SUBDIR:-.}'${PIN_STRIP:+, strip_prefix '$PIN_STRIP'}"
    fi
    if [[ "$queued" == "$listed" ]]; then
      echo "  MODULE.bazel: patches match the queue (names and order)"
    else
      echo "  MODULE.bazel: MISMATCH. queue: [$(echo -n "$queued" | tr '\n' ' ')] listed: [$(echo -n "$listed" | tr '\n' ' ')]"
      rc=1
    fi
    if [[ -d "$dir/.git" ]]; then
      echo "  fork: $dir ($(git -C "$dir" rev-list --count "$commit..HEAD" 2>/dev/null || echo '?') commit(s) over pin, $(git -C "$dir" status --porcelain | wc -l | tr -d ' ') dirty file(s))"
    else
      echo "  fork: none (run: tool/rules_fork.sh checkout $repo)"
    fi
    if [[ -f "$RC_USER" ]] && grep -qE "^common --override_module=${repo}=" "$RC_USER"; then
      echo "  override: ACTIVE in .bazelrc.user (builds use the fork, not the queue)"
    else
      echo "  override: none (builds use pin + queue)"
    fi
  done
  return $rc
}

case "${1:-}" in
  checkout) shift; cmd_checkout "$@" ;;
  export)   shift; cmd_export "$@" ;;
  check)    shift; cmd_check "$@" ;;
  status)   cmd_status ;;
  *) sed -n '2,10p' "${BASH_SOURCE[0]}" | sed 's/^# \{0,1\}//'; exit 2 ;;
esac
