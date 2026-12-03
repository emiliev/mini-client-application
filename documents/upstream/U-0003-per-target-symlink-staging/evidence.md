# U-0003 evidence

T-0082 run `20261128T1642-S0-N-d510bc9` (69 packages, 247 test targets; exclusive window, AC power).

## Created actions (BEP `actionSummary.actionData[].actionsCreated`)
| Build | Created | `Symlink` | Share |
|---|---|---|---|
| ios-debug app (`--config=sim`) | 92,333 | 90,221 | 97.7 % |
| `build --config=lint //...` | 727,495 | 709,739 | 97.6 % |

## Who owns the links (`aquery`, static)
- lint `//...`: 700,436 `Symlink` actions over 521 targets. 323 targets own ≥ 1,000 each, 649,052 in
  total: 165 `flutter_test` targets, 82 `dart_test` targets, 42 libraries and the 22 Flutter-closure
  codegen targets.
- One test target (`trivia_quiz:contract_test`): 2,244 links under `contract_test.dart_analyze.extpkgs/`
  (`flutter` 731, `flutter_localizations` 357, `sky_engine` 290, `intl` 290, `vector_math` 73,
  `flutter_test` 49, `async` 45, `test_api` 44, `material_color_utilities` 39, `dio` 38, …),
  205 under `contract_test.dart_analyze.proj/`.
- ios-debug app: 51,698 of the 90,217 links belong to the 21 codegen targets whose closure reaches
  Flutter (about 2,400 each, `…pkg_roots.<hash>/…`).

## Null builds (warm server; JSON trace phases)
| Build | Wall (BEP + launch) | "Load and analyze" | "Build artifacts" (execution phase) | Spawns |
|---|---|---|---|---|
| ios-debug | 3.35 s | 0.02 s | 3.17 s | 0 |
| device AOT | 3.27 s | 0.01 s | 3.12 s | 0 |
| `test //...` | 3.75 s | 0.01 s | 3.55 s | 0 |
| lint `//...` | 4.00 s | 0.03 s | 3.82 s | 0 |

These walls include the measurement instruments (JSON trace, BEP and JSON exec log). Their share is
measured separately: bare against instrumented null builds, pending at the time of writing.

## After a server restart
Null builds take 7.0 to 13.5 s ("Load and analyze" 2.6 to 8.1 s). `used-heap-size-after-gc` is
220 MB (ios-debug), 188 MB (AOT), 417 MB (`test //...`) and 469 MB (lint); the server's resident
footprint after a clean `//...` build is 3.5 to 4.0 GiB.

## Root cause and fix (T-0084)
Counts only (other builds on the machine; no times). Before = the consuming repo at `39a43963`; after = the same plus the patch. Each side used a fresh output base and the same command sequence.

### Families, lint `//...` (`aquery 'mnemonic("Symlink", set(//...))'`)
| Family | Declared by | Created | Executed in a clean build |
|---|---|---|---|
| `<t>.dart_analyze.extpkgs/<pkg>/…` | `project_staging.bzl` `_stage_external_links` | 560,691 (353 targets; 86 packages, 4,721 distinct files) | 0 |
| `<t>.pkg_roots.<digest>/…` | `common.bzl` `synth_package_config` | 89,153 (163 codegen targets) | 86,850 |
| `<t>.dart_analyze.proj/src/…` | `project_staging.bzl` `_stage_src_links` | 46,648 | 2,747 |
| kernel stages, summary roots, other | | 3,944 | 6,890 (all configurations) |

### Before and after
| Build | Created (BEP) | Executed (BEP) | `Symlink` (aquery) | Heap after restart + null build |
|---|---|---|---|---|
| lint `//...` | 728,120 → 167,947 | 110,919 → 110,919 | `set(//...)` 700,436 → 139,745 | 546 → 372 MB |
| `test --build_tests_only //...` | 604,258 → 148,059 | unchanged | `tests(//...)` 493,587 → 37,037 | 495 → 354 MB |
| ios-debug app | 92,466 → 92,466 | 87,837 → 87,837 | unchanged | 302 → 303 MB |
| device App.framework | 86,657 → 86,657 | 84,838 → 84,838 | unchanged | |

### Correctness
- **Output bytes.** First-party outputs of all four builds: 18,160 files, 0 differing, the same file set. This includes `mini_client_ios.ipa`, `App.framework/App` and `mini_client_app.dill`. Excluded: the staged trees, plus params and unused-inputs files, which only a locally run spawn writes.
- **Diagnostics.** A seeded tree had lint and format errors, a transitive-only import, and imports outside the closure (one of them a package whose shared copy exists in the same build). Its diagnostics and `dart fix` outputs are identical before and after, in summary mode and in source mode.
- **Fork suite.** `//dart/...` fails the same 6 targets as the unpatched queue and passes the 11 new tests.

### Repro (`repro/run.sh`, upstream pins)
| N | before: actions / `Symlink` / extpkgs | after: actions / `Symlink` / extpkgs |
|---|---|---|
| 1 | 1,502 / 1,483 / 1,480 | 24 / 3 / 0 |
| 8 | 12,016 / 11,864 / 11,840 | 192 / 24 / 0 |
