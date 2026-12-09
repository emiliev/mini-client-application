#!/bin/bash
W=${MC_WORKTREE:?}
cd "$W" || exit 1
mkdir -p documents/evidence/T-0093/fix1
O=documents/evidence/T-0093/fix1/ci_repo_cache_key.txt
{
  echo '$ actionlint .github/workflows/*.yml'
  actionlint .github/workflows/*.yml
  echo "exit=$?"
  echo
  echo '$ grep -n hashFiles .github/workflows/ci.yml'
  grep -n hashFiles .github/workflows/ci.yml
} > "$O" 2>&1
cat "$O"
