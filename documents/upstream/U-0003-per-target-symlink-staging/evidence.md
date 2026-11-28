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
