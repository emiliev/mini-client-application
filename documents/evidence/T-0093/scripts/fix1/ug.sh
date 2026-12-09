#!/bin/bash
# usage: ug.sh <cmd...>  runs a git command in the upstream monorepo clone
U=${MC_SCRATCH:?}/upstream
cd "$U" || exit 1
git -c credential.helper= "$@"
