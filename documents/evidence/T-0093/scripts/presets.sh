#!/bin/bash
cd /tmp/mc-T-0093-upstream/ai_rules_dart || exit 1
T=5bdd71e4
for f in dart/consumer.bazelrc dart/consumer_big_module.bazelrc dart/dev.bazelrc; do
  echo "=== $f"; git show "$T:rules_dart/$f" | grep -v -E '^\s*#|^\s*$'
done
echo "=== docs"; git ls-tree -r --name-only "$T" rules_dart/docs rules_flutter/docs | grep -i -E 'edit|dev-loop|fast|test'
