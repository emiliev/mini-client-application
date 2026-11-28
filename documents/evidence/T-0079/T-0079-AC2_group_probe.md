# T-0079-AC2: a flow joins a hand-built group, and a FW flow returns its result

HEAD `a94a36a0`, copy `/tmp/mc-T-0079-probe-engineer-Zt31Vr` (deleted afterwards)

- the copy: 6268 files; the two hand-written additions: `feature/characters/zz_universe_probe/mcgen.yaml`, `feature/zz_probe/zz_fw_probe/mcgen.yaml`
- PASS: mcgen gen zz_universe_probe zz_fw_probe
- PASS: mcgen wire
- PASS: mcgen buildgen
  - mcgen buildgen: 21 BUILD file(s), 4 written
- PASS: mcgen gen --check zz_universe_probe zz_fw_probe (idempotent)
- PASS: mcgen wire --check (idempotent)
- **FAIL**: mcgen buildgen --check (idempotent)
```
app/wiring/account_wiring/BUILD.bazel: up to date
app/wiring/chronicle_wiring/BUILD.bazel: up to date
app/wiring/commerce_wiring/BUILD.bazel: up to date
app/wiring/discovery_wiring/BUILD.bazel: up to date
app/wiring/library_wiring/BUILD.bazel: up to date
app/wiring/publishing_wiring/BUILD.bazel: up to date
app/wiring/universe_wiring/BUILD.bazel: out of date, line 126: "# mcgen:keep build" | "flutter_test("
app/wiring/zz_probe_wiring/BUILD.bazel: up to date
feature/auth/auth_signin/BUILD.bazel: up to date
feature/characters/characters_details/BUILD.bazel: up to date
feature/characters/characters_list/BUILD.bazel: up to date
feature/characters/characters_search/BUILD.bazel: up to date
feature/characters/zz_universe_probe/BUILD.bazel: up to date
feature/comics/comics_details/BUILD.bazel: up to date
feature/discovery/discovery_search/BUILD.bazel: up to date
feature/library/library_reading_list_editor/BUILD.bazel: up to date
feature/settings/settings_appearance/BUILD.bazel: up to date
feature/settings/settings_home/BUILD.bazel: up to date
feature/store/store_home/BUILD.bazel: up to date
feature/trivia/trivia_quiz/BUILD.bazel: up to date
feature/zz_probe/zz_fw_probe/BUILD.bazel: up to date
mcgen buildgen: 21 BUILD file(s), 1 out of date
```

## Files mcgen wrote in the copy

```
app/mini_client/lib/src/wirings.dart
app/mini_client/pubspec.yaml
app/mini_client/wirings.bzl
app/wiring/app_core/lib/src/locations/generated_locations.dart
app/wiring/universe_wiring/.mcgen/wire.json
app/wiring/universe_wiring/BUILD.bazel
app/wiring/universe_wiring/lib/src/di/universe_wiring_di_initializer.dart
app/wiring/universe_wiring/lib/src/navigators/zz_universe_probe_navigator_impl.dart
app/wiring/universe_wiring/lib/src/routes/universe_generated_routes.dart
app/wiring/universe_wiring/lib/src/routes/universe_generated_targets.dart
app/wiring/universe_wiring/lib/universe_wiring.dart
app/wiring/universe_wiring/pubspec.yaml
app/wiring/universe_wiring/test/generated_routes_test.dart
app/wiring/zz_probe_wiring/.mcgen/wire.json
app/wiring/zz_probe_wiring/BUILD.bazel
app/wiring/zz_probe_wiring/lib/src/di/di_initializer.dart
app/wiring/zz_probe_wiring/lib/src/di/zz_probe_wiring_di_initializer.dart
app/wiring/zz_probe_wiring/lib/src/navigators/zz_fw_probe_navigator_impl.dart
app/wiring/zz_probe_wiring/lib/src/routes/route_targets.dart
app/wiring/zz_probe_wiring/lib/src/routes/route_targets_impl.dart
app/wiring/zz_probe_wiring/lib/src/routes/zz_probe_routes.dart
app/wiring/zz_probe_wiring/lib/zz_probe_wiring.dart
app/wiring/zz_probe_wiring/pubspec.yaml
app/wiring/zz_probe_wiring/test/routes_test.dart
feature/characters/zz_universe_probe/.mcgen/manifest.json
feature/characters/zz_universe_probe/BUILD.bazel
feature/characters/zz_universe_probe/l10n.yaml
feature/characters/zz_universe_probe/lib/src/di/di_initializer.dart
feature/characters/zz_universe_probe/lib/src/di/flow_scope.dart
feature/characters/zz_universe_probe/lib/src/domain/api/zz_universe_probe_api.dart
feature/characters/zz_universe_probe/lib/src/domain/model/comic.dart
feature/characters/zz_universe_probe/lib/src/domain/model/comic_dto.dart
feature/characters/zz_universe_probe/lib/src/domain/model/comic_id.dart
feature/characters/zz_universe_probe/lib/src/domain/model/comic_mapper.dart
feature/characters/zz_universe_probe/lib/src/domain/model/comics_query.dart
feature/characters/zz_universe_probe/lib/src/domain/repository/zz_universe_probe_repository.dart
feature/characters/zz_universe_probe/lib/src/flow/zz_universe_probe_flow.dart
feature/characters/zz_universe_probe/lib/src/flow/zz_universe_probe_flow_state.dart
feature/characters/zz_universe_probe/lib/src/l10n/zz_universe_probe_de.arb
feature/characters/zz_universe_probe/lib/src/l10n/zz_universe_probe_en.arb
feature/characters/zz_universe_probe/lib/src/l10n/zz_universe_probe_en_XA.arb
feature/characters/zz_universe_probe/lib/src/navigator/zz_universe_probe_navigator.dart
feature/characters/zz_universe_probe/lib/src/presentation/bloc/comic_preview_bloc.dart
feature/characters/zz_universe_probe/lib/src/presentation/bloc/zz_universe_probe_bloc.dart
feature/characters/zz_universe_probe/lib/src/presentation/bloc/zz_universe_probe_event.dart
feature/characters/zz_universe_probe/lib/src/presentation/bloc/zz_universe_probe_state.dart
feature/characters/zz_universe_probe/lib/src/presentation/page/comic_preview_page.dart
feature/characters/zz_universe_probe/lib/src/presentation/page/zz_universe_probe_page.dart
feature/characters/zz_universe_probe/lib/src/presentation/widget/comic_tile.dart
feature/characters/zz_universe_probe/lib/src/presentation/widget/failure_message.dart
feature/characters/zz_universe_probe/lib/zz_universe_probe.dart
feature/characters/zz_universe_probe/pubspec.yaml
feature/characters/zz_universe_probe/test/architecture/architecture_test.dart
feature/characters/zz_universe_probe/test/contract/comics_api_contract_test.dart
feature/characters/zz_universe_probe/test/feature/step/i_dont_see_the_comic_preview.dart
feature/characters/zz_universe_probe/test/feature/step/i_open_the_comics_list.dart
feature/characters/zz_universe_probe/test/feature/step/i_scroll_the_comics_list_until_i_see.dart
feature/characters/zz_universe_probe/test/feature/step/i_scroll_the_comics_list_until_the_next_page_loads.dart
feature/characters/zz_universe_probe/test/feature/step/i_see_the_comic_preview_for.dart
feature/characters/zz_universe_probe/test/feature/step/i_see_the_first_comics_in_title_order_with_their_bundled_art.dart
feature/characters/zz_universe_probe/test/feature/step/the_app_was_asked_to_open_comic.dart
feature/characters/zz_universe_probe/test/feature/step/the_comics_list_keeps_its_scroll_position.dart
feature/characters/zz_universe_probe/test/feature/step/the_comics_list_shows_comics.dart
feature/characters/zz_universe_probe/test/feature/util/zz_universe_probe_env.dart
feature/characters/zz_universe_probe/test/feature/zz_universe_probe.feature
feature/characters/zz_universe_probe/test/feature/zz_universe_probe_empty.feature
feature/characters/zz_universe_probe/test/flow_scope_test.dart
feature/zz_probe/zz_fw_probe/.mcgen/manifest.json
feature/zz_probe/zz_fw_probe/BUILD.bazel
feature/zz_probe/zz_fw_probe/l10n.yaml
feature/zz_probe/zz_fw_probe/lib/src/di/di_initializer.dart
feature/zz_probe/zz_fw_probe/lib/src/di/flow_scope.dart
feature/zz_probe/zz_fw_probe/lib/src/domain/model/shelf_id.dart
feature/zz_probe/zz_fw_probe/lib/src/domain/repository/zz_fw_probe_repository.dart
feature/zz_probe/zz_fw_probe/lib/src/flow/zz_fw_probe_flow.dart
feature/zz_probe/zz_fw_probe/lib/src/flow/zz_fw_probe_flow_state.dart
feature/zz_probe/zz_fw_probe/lib/src/l10n/zz_fw_probe_de.arb
feature/zz_probe/zz_fw_probe/lib/src/l10n/zz_fw_probe_en.arb
feature/zz_probe/zz_fw_probe/lib/src/l10n/zz_fw_probe_en_XA.arb
feature/zz_probe/zz_fw_probe/lib/src/navigator/zz_fw_probe_navigator.dart
feature/zz_probe/zz_fw_probe/lib/src/presentation/bloc/zz_fw_probe_bloc.dart
feature/zz_probe/zz_fw_probe/lib/src/presentation/bloc/zz_fw_probe_event.dart
feature/zz_probe/zz_fw_probe/lib/src/presentation/bloc/zz_fw_probe_state.dart
feature/zz_probe/zz_fw_probe/lib/src/presentation/form/zz_fw_probe_form.dart
feature/zz_probe/zz_fw_probe/lib/src/presentation/page/zz_fw_probe_step_page.dart
feature/zz_probe/zz_fw_probe/lib/src/presentation/widget/messages.dart
feature/zz_probe/zz_fw_probe/lib/zz_fw_probe.dart
feature/zz_probe/zz_fw_probe/pubspec.yaml
feature/zz_probe/zz_fw_probe/test/architecture/architecture_test.dart
feature/zz_probe/zz_fw_probe/test/feature/step/i_am_on_step.dart
feature/zz_probe/zz_fw_probe/test/feature/step/i_enter_in_the_field.dart
feature/zz_probe/zz_fw_probe/test/feature/step/i_open_the_shelf_flow.dart
feature/zz_probe/zz_fw_probe/test/feature/step/the_error_shows_under_the_field.dart
feature/zz_probe/zz_fw_probe/test/feature/step/the_field_shows.dart
feature/zz_probe/zz_fw_probe/test/feature/step/the_flow_completed_with.dart
feature/zz_probe/zz_fw_probe/test/feature/step/the_flow_has_not_completed.dart
feature/zz_probe/zz_fw_probe/test/feature/step/the_session_ends_elsewhere.dart
feature/zz_probe/zz_fw_probe/test/feature/util/zz_fw_probe_env.dart
feature/zz_probe/zz_fw_probe/test/feature/zz_fw_probe.feature
feature/zz_probe/zz_fw_probe/test/flow_scope_test.dart
pubspec.yaml
```

- PASS: bazel build --config=sim //app/mini_client:mini_client_ios
- PASS: bazel test --lockfile_mode=error //...
  - Executed 3 out of 256 tests: 256 tests pass.
  - //feature/characters/zz_universe_probe:bdd_test PASSED
  - //feature/characters/zz_universe_probe:flow_scope_test PASSED
  - //feature/zz_probe/zz_fw_probe:bdd_test PASSED
  - //feature/zz_probe/zz_fw_probe:flow_scope_test PASSED
  - //app/wiring/universe_wiring:generated_routes_test PASSED
  - //app/wiring/universe_wiring:routes_test PASSED
  - //app/wiring/zz_probe_wiring:routes_test PASSED
  - //app/mini_client:catalogue_test PASSED
  - //app/mini_client:analytics_screens_test PASSED

## //app/mini_client:catalogue_test in the copy

```
  PASS  T-0074-AC3 a link opens the catalogue with home under it, listing every generated flow
  PASS  T-0074-AC3 the catalogue opens zz_universe_probe at its route, and Back returns to the catalogue
  PASS  T-0074-AC3 the catalogue opens zz_fw_probe at its route, and Back returns to the catalogue
  PASS  T-0074-AC3 a catalogue tile pushes its location, and Back returns to the catalogue; an unwired one does nothing
```

## //app/wiring/zz_probe_wiring:routes_test in the copy

```
  PASS  the zz_fw_probe route returns its flow's result to the caller (GeneratedFlows)
  PASS  every GeneratedLocations entry of the zz_probe group equals its typed route
  PASS  every route of the zz_probe group is named and absolute
```

## //app/wiring/universe_wiring:generated_routes_test in the copy

```
  PASS  every GeneratedLocations entry of the universe group equals its typed route
  PASS  every route of the universe group is named and absolute
```

**FAIL T-0079-AC2**
