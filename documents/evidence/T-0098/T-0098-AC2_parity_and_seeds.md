# T-0098-AC2: parity and the seeds control on the bumped tree

Given the bumped tree (`c1811bf1`: rules_dart-v1.1.0 / rules_flutter-v1.1.0, the queue empty), when the parity
check and the seeds control run, then every seed has the verdict it had before or a better one, and no
diagnostic is Bazel-missed.

- **Parity** (`tool/checks/T-0097-AC2_analyzer_parity.sh --ref HEAD`): `step9/parity.md`, `step9/parity.json`.
  `RESULT: PASS (table complete; 0 stock-only diagnostic(s) without a known cause, 0 Bazel-only)`.
  Against T-0097's last run (`documents/evidence/T-0097/parity-s3b.md`, rules 0.44.0 / 0.49.0 with the queue
  patches), the seeds table differs in one row:

  | Seed | Before | After |
  |---|---|---|
  | S14, a lint in a committed `*.g.dart` | Bazel only (U-0013) | **same (none)** (#241) |

  Every other seed has the same verdict. S16 (a file in no target), S17 (a standalone tool package) and S20 (a
  package-level options file) stay "stock only" for the causes T-0097 recorded; outside the seeds, the stock-only
  list is the same 4 known causes (two `pubspec.yaml` diagnostics, the vendored `flow_builder`) and Bazel-only
  is empty, before and after.
- **Seeds control** (`tool/checks/T-0097-S3_split_summaries_seeds.sh`): `step9/seeds_control.md`, `RESULT: PASS`.
  Rows 1 to 6 as in T-0097; row 7 (information) improved: `session`, a split library with sibling dependencies,
  is analysed against summaries (48 summaries, no framework source) instead of from source (#334, U-0016).
