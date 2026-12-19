# T-0098 review item 2: `analyzer_fix_outputs=false` under `common` (was `test`)

## DartFix in the lint graph (`aquery --config=lint 'deps(//...)' --output=summary`)

| | `DartFix` | `DartAnalyze` | `DartFormat` |
|---|---|---|---|
| Before (the line under `test`, HEAD `9c0892c5`) | 722 | 721 | 549 |
| After (under `common`) | **0** (no `DartFix` line) | 721 | 549 |

## `build`, `test`, lint on one server, after the change

```
-- tool/bazelw build //...
   INFO: Build completed successfully, 6312 total actions
   rc=0
-- tool/bazelw test //...
   INFO: Build completed successfully, 505 total actions
   Executed 0 out of 504 tests: 504 tests pass.
   rc=0
-- tool/bazelw build --config=lint //...
   INFO: Build completed successfully, 3257 total actions
   rc=0
```

No command printed "discarding analysis cache" (each command's whole log was searched for it). Before the change
every switch did: `ci-local/gate-2.log`, `ci-local/gate-3.log` and `ci-local-final/gate-3.log` hold "Build option
--@@ai_rules_dart+//dart:analyzer_fix_outputs has changed, discarding analysis cache"; the standalone repro is
`documents/upstream/U-0017-consumer-preset-test-only-fix-outputs/repro/run-2026-12-19.txt`.
