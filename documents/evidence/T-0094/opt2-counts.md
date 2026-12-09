# T-0094 OPT 2: asset and font data only on the tests that load them (counts, no timing)

Before: `36681544` (after OPT 1). After: `cb6c1df8`. Every run is on a private clone, with its own output base, on battery and a shared machine.

## The rule, by evidence (`tool/perf/data_probe.py`)
Three `test --keep_going //...` runs of `36681544`: as is (`T0094-probe-none`), with `//utility/mc_fixtures_media:asset_files` stripped from every test (`T0094-probe-assets`, 85 BUILD files), and with `//utility/mc_ds_theme:fonts` stripped (`T0094-probe-fonts`, 95 BUILD files and the `mc_bdd_tests` macro). The owning packages kept their own.

- **Without the image assets** 15 targets fail or crash, and the other 159 of the 174 that list them pass:
  - the 8 golden suites;
  - `mc_ds_media:image_test`;
  - the 6 fixture `provider_contract_test`s.
- **Without the fonts** 196 of the 225 fail: every BDD suite, 97 widget tests, 9 app tests and 5 goldens.
  - The cause is one line: `mc_test_utils`' session helper calls `mcLoadFonts()`, which throws "Inter fonts not found". So a test needs the fonts exactly when it starts a session through `mc_test_utils` or draws goldens.
  - The 28 that passed without them are the app's 12 route tests, the 7 wiring groups' `generated_routes_test`, `app_core:appearance_shell_test` and 8 DS widget tests (cards, charts ×2, lists ×2, media ×2, overlays).
- Dropping the fonts from more tests would need the session helper to stop loading Inter, so those tests would measure text in Ahem. That changes what they test, so it is not done here. It is an option if the TL wants it, and would need another probe run.

## The change
- **`buildgen`:**
  - no assets on the BDD suite;
  - assets on shared tests only for the golden suite;
  - no fonts on a generated group's `generated_routes_test`.
- **The two bricks** match `buildgen`.
- **Hand-written BUILD files**, target by target: the app, the DS kits, and the five wiring groups' `routes_test` (assets only).
- `buildgen --check` is clean (91 files), and the `mcgen` suite passes (481).

**Gates:** `tool/checks/tl_merge_gates.sh` on `cb6c1df8`, with the full `tool/gen.sh --check --all` (1,093 s): all 20 green, 500 of 500 tests, tree clean. The merge with `origin/main` (`4a02ca88`) brings only `CLAUDE.md` and documents. No golden file changed: no `.png` in `git diff 36681544 cb6c1df8`, and every golden suite passes.

## Counts
| | Before | After |
|---|---|---|
| tests listing `asset_files` | 174 | **16** (the 15 above and `mc_fixtures_media:bundled_image_resolver_test`) |
| tests listing `fonts` | 225 | **197** |
| E11, an image edit: test actions re-run | 174 | **16** (−91 %) |
| E11: `FlutterAssets` re-run | 219 | 219 |
| E11: spawns | 393 | 235 |
| runfiles entries over all 500 tests | 47,049 | **35,505** (−24.5 %) |
| JUnit cases (`tool/perf/junit_cases.py`, every testlogs directory) | 5,592 on 500 targets, all pass | **identical**, all pass |

| blast radius of an image file (`bazel query`, the floor) | 219 | 219 |
| blast radius of a font file (`Inter-Bold.ttf`) | 307 | 307 |

- **E11:** every test whose library closure reaches `mc_fixtures_media` still rebuilds its asset bundle, because the library's own pubspec assets put the image in it. But only the 16 bundles that carry the image files change; the others come out byte-identical, so their tests are cut off. The static file radius of an image (219) and of a font file (307) are unchanged for the same reason: the libraries' pubspecs, not the tests' `data`, carry those files.

**Runfiles staged per test** (entries from each test's `*.runfiles_manifest`, which is reliable; median per class):

| class | tests | before | after | data that left |
|---|---|---|---|---|
| unit (`dart_test`) | 157 | 161 | 161 | none (they never had it) |
| widget | 206 | 28 | 17 | the 72 images (288 KiB) from 140 tests, the 6 font files (about 2 MiB) from 8 |
| BDD | 85 | 89 | 17 | the 72 images from all 85 |
| golden (by the harness marker) | 8 | 102 | 96 | kept: they need both |
| app (`//app/...`) | 44 | 15 | 10 | the images from 14, the fonts from 19 |

- **Bytes, from the data sets' sizes:** about 44 MiB fewer runfiles bytes over the build (158 tests × 288 KiB of images, plus 28 tests × about 2 MiB of fonts).
- The probe's own byte totals are not reliable: a test served from the disk cache never materialises its runfiles, so the sizes it reads are missing for those tests.
- **What dominates a test's runfiles is not this data.** A pure-Dart test stages about 239 MB (the Dart SDK again, as its links do; candidate 5), and a Flutter test 68 to 105 MB (the engine and tester).
