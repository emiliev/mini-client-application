#!/bin/bash
# aq.sh <worktree> <side> <outdir>: aquery mnemonic summaries for B1, B3, B4 and a grep of
# every action's command line for generator executables.
W="$1"; SIDE="$2"; O="$3"
cd "$W" || exit 1
OB=/tmp/mc-ob-T-0086-verifier-$SIDE
q() { # name, flags..., expr
  local n=$1; shift
  tool/bazelw --output_base=$OB aquery "$@" --output=summary > "$O/aq-$n-$SIDE.summary.txt" 2>/dev/null
  echo "$n summary exit=$?"
  tool/bazelw --output_base=$OB aquery "$@" --output=text 2>/dev/null > "$O/aq-$n-$SIDE.text.tmp"
  echo "$n text exit=$? actions=$(grep -c '^action ' "$O/aq-$n-$SIDE.text.tmp")"
  grep -oiE '[^ ]*(build_runner|codegen|gen_l10n|gen-l10n|bdd_feature|bdd_suite|bdd_step|injectable_gen|injectable_shim|retrofit_shim|freezed|json_serializable|go_router_builder|mc_gen|tool/gen)[^ ]*' "$O/aq-$n-$SIDE.text.tmp" | sort | uniq -c | sort -rn | head -40 > "$O/aq-$n-$SIDE.generator_words.txt"
  rm -f "$O/aq-$n-$SIDE.text.tmp"
}
q B1 --config=sim 'deps(//app/mini_client:mini_client_ios)'
q B3 --output_groups=+dart_analyze,+dart_format 'deps(tests(//...))'
q B4 --config=lint 'deps(//...)'
