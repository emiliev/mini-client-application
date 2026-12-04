# T-0065-AC5: tool/mcgen gates

HEAD `01dd54eb`

- PASS: pub get --offline in tool/mcgen
- PASS: pub get --offline in tool/loc
- **FAIL**: format gate with nested .dart_tool in tool/mcgen and tool/loc (P-117)
```
Changed tool/mcgen/test/analyze_fw_test.dart
Changed tool/mcgen/test/analyze_sc_test.dart
Changed tool/mcgen/test/analyze_st_test.dart
Formatted 3425 files (3 changed) in 3.79 seconds.
```
- PASS: dart analyze tool/mcgen
- PASS: dart test tool/mcgen
  - 02:09 +482: All tests passed!
- PASS: T-0092 the generators-tagged tests run, none skipped
- PASS: pubspec.lock unchanged against origin/main
- PASS: MODULE.bazel.lock unchanged against origin/main
- PASS: pub get --offline in tool/gen
- PASS: dart analyze tool/gen
- PASS: dart test tool/gen
  - 00:08 +51 ~1: All tests passed!

**FAIL T-0065-AC5**
