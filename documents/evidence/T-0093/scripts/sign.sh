#!/bin/bash
# T-0093: why the released macOS pub scanner is killed (exit 137): compare code signatures.
E=/tmp/mc-ob-T-0093-eng/external
P="$E/ai_rules_dart++dart+dart_pub_scanner/dartaotruntime"
echo "== released scanner runtime: $P"
codesign -dv "$P" 2>&1 | grep -E 'Identifier|flags|Signature|Authority|TeamIdentifier'
echo "-- entitlements:"; codesign -d --entitlements - "$P" 2>&1 | tail -8
echo
S="$(find "$E" -maxdepth 5 -path '*bin/dartaotruntime' 2>/dev/null | head -1)"
echo "== an SDK runtime: $S"
if [[ -n "$S" ]]; then
  codesign -dv "$S" 2>&1 | grep -E 'Identifier|flags|Signature|Authority|TeamIdentifier'
  echo "-- entitlements:"; codesign -d --entitlements - "$S" 2>&1 | tail -8
  echo "-- the released scanner snapshot under the SDK runtime:"
  "$S" "$E/ai_rules_dart++dart+dart_pub_scanner/scanner" --help > /tmp/mc-T-0093-scan2.out 2>&1; echo "rc=$?"; head -3 /tmp/mc-T-0093-scan2.out
fi
echo
echo "== the scanner snapshot"
file "$E/ai_rules_dart++dart+dart_pub_scanner/scanner"
log show --last 10m --predicate 'eventMessage CONTAINS[c] "dartaotruntime" OR eventMessage CONTAINS[c] "CODE SIGNING"' --style compact 2>/dev/null | grep -i -E 'kill|code sign|cs_' | tail -5
