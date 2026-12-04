| mcgen fixtures | 1 |
| mcgen spec synth (10 module(s)) | 19 |
| mcgen gen (with analysis) 10 module(s) | 282 |
| mcgen wire | 8 |
| mcgen buildgen | 5 |
| tool/gen.sh on 17 package(s), after wire (ADR-0019) | 237 |
| fvm dart pub get --offline | 1 |
| bazel build --config=lint (mc_analysis, format) | 2 |
| bazel test (uncached) | 14 |
| bazel build --config=sim //app/mini_client:mini_client_ios | 2 |
| bazel test //app/... (the catalogue screen opens every wired flow) | 2 |
| mcgen gen --check (idempotent) | 3 |
| mcgen wire --check | 3 |
| mcgen buildgen --check | 2 |
| mcgen fixtures --check | 2 |
| tool/gen.sh --check --since 6c1d52ca (changed packages and their dependents) | 805 |
| tool/gen.sh --check --all | 1060 |
