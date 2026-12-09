#!/bin/bash
# usage: show.sh <rev> <path> [sed-range]   (reads from the upstream monorepo clone)
U=${MC_SCRATCH:?}/upstream
cd "$U" || exit 1
if [ -n "$3" ]; then git show "$1:$2" | sed -n "$3"; else git show "$1:$2"; fi
