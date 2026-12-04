| mcgen fixtures | 1 |
| mcgen spec synth (10 module(s)) | 11 |
| mcgen gen (with analysis) 10 module(s) | 170 |
| mcgen wire | 3 |
| mcgen buildgen | 1 |
| tool/gen.sh on 17 package(s), after wire (ADR-0019) | 155 |
| fvm dart pub get --offline | 0 |
| bazel build --config=lint (mc_analysis, format) | 11 |
| bazel test (uncached) | 15 |
| bazel build --config=sim //app/mini_client:mini_client_ios | 10 |
| bazel test //app/... (the catalogue screen opens every wired flow) | 40 |
| mcgen gen --check (idempotent) | 2 |
| mcgen wire --check | 2 |
| mcgen buildgen --check | 1 |
| mcgen fixtures --check | 2 |
| tool/gen.sh --check --since 5671c01b (changed packages and their dependents) | 196 |
| tool/gen.sh --check --all | 918 |
