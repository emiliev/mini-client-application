#!/bin/bash
W=<worktree>
cd "$W" || exit 1
echo "# item1 at $(git rev-parse HEAD)"
echo '$ tool/rules_fork.sh check'
tool/rules_fork.sh check 2>&1; echo "exit=$?"
echo '$ ls third_party/rules_patches/*/*.patch'
ls third_party/rules_patches/*/*.patch
echo '$ patches listed in MODULE.bazel'
grep -o '//third_party/rules_patches/[^"]*' MODULE.bazel
echo '$ ls -la .bazelrc.user'
ls -la .bazelrc.user 2>&1
echo '$ git ls-files .bazelrc.user (expect empty)'
git ls-files .bazelrc.user
for p in 0001 0002 0003; do
  f=$(ls third_party/rules_patches/ai_rules_dart/$p-*.patch)
  echo "$ blob sha of $f: HEAD vs origin/main"
  echo "HEAD=$(git rev-parse HEAD:$f) main=$(git rev-parse origin/main:$f)"
  cmp <(git show HEAD:$f) <(git show origin/main:$f) && echo "byte-identical"
done
echo '$ git diff --stat origin/main -- third_party/rules_patches/ai_rules_flutter (expect empty)'
git diff --stat origin/main -- third_party/rules_patches/ai_rules_flutter
echo '$ git diff origin/main -- MODULE.bazel'
git diff origin/main -- MODULE.bazel
echo '$ git diff --stat origin/main...HEAD'
git diff --stat origin/main...HEAD
