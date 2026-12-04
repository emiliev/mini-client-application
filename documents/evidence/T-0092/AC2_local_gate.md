# T-0065-AC5: tool/mcgen gates

HEAD `9ebd4002`

- PASS: pub get --offline in tool/mcgen
- PASS: pub get --offline in tool/loc
- PASS: format gate with nested .dart_tool in tool/mcgen and tool/loc (P-117)
- PASS: dart analyze tool/mcgen
- PASS: dart test tool/mcgen
  - 02:40 +482: All tests passed!
- PASS: T-0092 the generators-tagged tests run, none skipped
- PASS: pubspec.lock unchanged against origin/main
- PASS: MODULE.bazel.lock unchanged against origin/main
- PASS: pub get --offline in tool/gen
- PASS: dart analyze tool/gen
- PASS: dart test tool/gen
  - 00:04 +51 ~1: All tests passed!

**PASS T-0065-AC5**
