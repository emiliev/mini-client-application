#!/bin/bash
# Evidence for item 4: DartKernelBig is never multiplex at the target.
F=${MC_SCRATCH:?}/T-0093-engineer/fix1
O=${MC_WORKTREE:?}/documents/evidence/T-0093/fix1/dartkernelbig_singleplex.txt
T=rules_flutter-v0.49.0
{
  echo "# Monorepo tag $T (its rules_dart/ tree is rules_dart-v0.44.0's). Read from a credential-less clone."
  echo
  echo "\$ git grep -n -i 'supports-multiplex' $T -- rules_dart rules_flutter"
  "$F/ug.sh" grep -n -i 'supports-multiplex' "$T" -- rules_dart rules_flutter
  echo "exit=$? (1 = no match)"
  echo
  echo "\$ git grep -n 'DartKernelBig' $T -- rules_dart/dart/private/dart_kernel.bzl"
  "$F/ug.sh" grep -n 'DartKernelBig' "$T" -- rules_dart/dart/private/dart_kernel.bzl
  echo
  echo "# kernel_module_action, the one ctx.actions.run whose mnemonic is kernel_mnemonic(...) (lines 1187-1222):"
  "$F/show.sh" "$T" rules_dart/dart/private/dart_kernel.bzl 1187,1222p
} > "$O" 2>&1
wc -c "$O"
