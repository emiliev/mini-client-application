#!/bin/bash
# usage: clone.sh <commit> <dest>  - a private clone of the worktree's repository at <commit>
set -euo pipefail
W=${MC_WORKTREE:?}
rm -rf "$2"
git -c credential.helper= clone -q --no-hardlinks "$W" "$2"
cd "$2"
git -c advice.detachedHead=false checkout -q "$1"
git log --oneline -1
