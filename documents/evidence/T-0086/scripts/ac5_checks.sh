#!/bin/bash
# T-0086-AC5: every mcgen check on the tree. Run from the repo root.
set -u
M=(fvm dart run tool/mcgen/bin/mcgen.dart)
run() { echo "\$ mcgen $*"; "${M[@]}" "$@" 2>&1 | tail -3; echo "exit=${PIPESTATUS[0]}"; }
run gen --check feature/*/*
run wire --check
run buildgen --check
run check --all
run spec lint --all
