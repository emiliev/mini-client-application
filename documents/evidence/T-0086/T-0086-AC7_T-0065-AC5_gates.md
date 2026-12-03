# T-0065-AC5: tool/mcgen gates

HEAD `60131e20`

- PASS: pub get --offline in tool/mcgen
- PASS: pub get --offline in tool/loc
- PASS: format gate with nested .dart_tool in tool/mcgen and tool/loc (P-117)
- PASS: dart analyze tool/mcgen
- PASS: dart test tool/mcgen
  - 01:57 +421: All tests passed!
- PASS: pubspec.lock unchanged against origin/main
- PASS: MODULE.bazel.lock changed together with the rules patch queue in this branch (MODULE.bazel or third_party/rules_patches/ differ from origin/main): expected, review the queue change
- PASS: pub get --offline in tool/gen
- PASS: dart analyze tool/gen
- PASS: dart test tool/gen
  - 00:15 +36: All tests passed!

**PASS T-0065-AC5**
