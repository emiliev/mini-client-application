#!/bin/bash
# T-0093: re-derive gate 13's generator rule kinds and mnemonics from the pinned rules' source
# (rules_dart-v0.44.0 / rules_flutter-v0.49.0 as fetched into the output base).
E=/tmp/mc-ob-T-0093-eng/external
cd "$E" || exit 1
echo "# gate 13 derivation at rules_dart-v0.44.0 / rules_flutter-v0.49.0"
echo
echo "## rule() definitions whose name says build_runner, gen-l10n, codegen or generate (non-test files)"
find -L ai_rules_dart+/dart ai_rules_flutter+/flutter -name '*.bzl' -not -path '*/test/*' -not -path '*/tests/*' -print0 \
  | xargs -0 grep -n -E '^[a-z0-9_]+ = rule\(' \
  | sed -E 's#^([^:]+):[0-9]+:([a-z0-9_]+) = rule.*#\2  (\1)#' \
  | grep -i -E 'build_runner|gen_?l10n|codegen|generat' | sort
echo
echo "## literal mnemonics that say build_runner, l10n, codegen or gen"
find -L ai_rules_dart+ ai_rules_flutter+ -name '*.bzl' -print0 \
  | xargs -0 grep -h -o -E 'mnemonic *= *"[A-Za-z0-9]+"' \
  | sed -E 's/.*"(.*)"/\1/' | sort -u | grep -i -E 'build_?runner|l10n|codegen|gen'
echo
echo "## the implicit gen-l10n target"
grep -n 'L10N_TARGET *=' ai_rules_flutter+/flutter/private/flutter_gen_l10n.bzl
echo
echo "## the guard's lists (tool/checks/lib/no_generator_in_build.py)"
python3 -I -c "import sys; sys.path.insert(0, '<home>/projects/flutter/mini-client/.claude/worktrees/agent-a6776df9002928839/tool/checks/lib'); import no_generator_in_build as g; print('kinds:', ', '.join(g.GENERATOR_KINDS)); print('mnemonics:', ', '.join(g.GENERATOR_MNEMONICS))"
