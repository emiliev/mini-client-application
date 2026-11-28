# T-0079-AC1: the 7 wiring groups' BUILD files are graph-neutral in buildgen's form

- **Before:** the branch with the route specs and wire's Dart files in place (`78a9537d` plus the work tree), and the hand-written wiring BUILD files.
- **After:** the 7 `app/wiring/<group>_wiring/BUILD.bazel` files rewritten into `wiringBuild`'s form:
  1. a mechanical variable rewrite: `_NAVIGATOR = "x"` with `srcs = [_NAVIGATOR]` becomes a one-item `_NAVIGATORS` list, and universe's `_ROUTES` string with its two `dart_codegen` calls becomes the `_ROUTES` dict with the two comprehensions. Both expand to the same targets with the same names;
  2. `mcgen buildgen --adopt`: `# keep` on the hand-written `_DEPS` item (`//utility/mc_api_auth`) the imports do not explain; the statements that still differ moved verbatim into the hand region (the `_stage` that lists the route libraries; the tests' `data`).
- `mcgen buildgen --check` then reports all 18 covered BUILD files up to date.
- Captured with `tool/mcgen/tool/T-0074-AC1_graph.sh DIR` (Bazel 9.3.0, output base `/tmp/mc-ob-T-0079-engineer`).

| View | Before | After | Same |
|---|---|---|---|
| `deps.txt` | 10776 lines, sha256 `61d4b5e2447c5943…` | 10776 lines, sha256 `61d4b5e2447c5943…` | yes |
| `label_kind.txt` | 10776 lines, sha256 `a1f31afffe9e1b76…` | 10776 lines, sha256 `a1f31afffe9e1b76…` | yes |
| `edges.txt` | 29992 lines, sha256 `485f40c3e28443a1…` | 29992 lines, sha256 `485f40c3e28443a1…` | yes |
| `build.txt` | 7248 lines, sha256 `7ceb390911619b0f…` | 7248 lines, sha256 `7ceb390911619b0f…` | yes |

The four views are the same as in [T-0074-AC1_graph_neutral.md](../T-0074/T-0074-AC1_graph_neutral.md): the labels of `deps(//...)`, their rule kinds, every edge, and every in-repo target's attributes, with list items sorted.
