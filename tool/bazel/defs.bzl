"""mini-client macros over rules_dart / rules_flutter (plan 03 KD5).

`mcgen buildgen` emits calls to these for the packages it covers; the other
BUILD files call them by hand.
"""

load("@rules_flutter//flutter:defs.bzl", "flutter_test")

# The iOS device families of every app (plan 03 §5: iPhone only). rules_flutter >= 1.0.0 defaults
# `flutter_ios_app(families)` to iPhone and iPad, as stock `flutter create` does; iPad support is a product
# decision that is not taken (T-0098 review).
MC_IOS_FAMILIES = ["iphone"]

# The committed generator outputs, by path inside a package (ADR-0019,
# T-0086): `tool/gen.sh` writes them and `tool/gen.sh --check` guards them.
# Libraries glob them as ordinary sources; this list is for the globs that
# must leave them out (the R4/R15 purity lists of hand-written files). Mirrors
# `generatedGlobs` in tool/gen/lib/src/workspace.dart.
MC_GENERATED_DART = [
    "**/*.g.dart",
    "**/*.freezed.dart",
    "lib/src/di/*.config.dart",
    "lib/src/l10n/*_l10n*.dart",
    "test/feature/*_test.dart",
    "test/feature/bdd_test_main.dart",
]

def mc_bdd_tests(
        name,
        lib,
        package_name,
        features,
        steps = [],
        setup = None,
        deps = [],
        data = [],
        language_version = "3.13",
        size = "medium",
        shard_count = None,
        tags = [],
        **kwargs):
    """One aggregated BDD test target for a package (plan 05 §5.2, KD6).

    The tests are generated and committed (`tool/gen.sh`, ADR-0019): one
    `test/feature/<stem>_test.dart` per `.feature` and the entry file
    `test/feature/bdd_test_main.dart` that runs them all. This is one
    `flutter_test` named `name` over them; no generator runs in the build.

    Args:
        name: The test target; must be `bdd_test`.
        lib: The package's library target.
        package_name: The Dart package name.
        features: The `.feature` files, all directly under `test/feature/`
            (`glob(["test/feature/*.feature"])`); each needs its committed
            `<stem>_test.dart`.
        steps: Hand-written step and util files (`test/feature/step/*.dart`,
            `test/feature/util/*.dart`).
        setup: Optional Dart file under `test/feature/` with a `void`,
            `Future<void>` or `FutureOr<void>` `bddSetUpAll()`, run once in
            `setUpAll` (fixture sets). tool/gen.sh reads it from this call, so
            the committed suite main imports exactly this file.
        deps: What the suite's files import beyond `lib`, flutter and
            flutter_test: the shared steps (`//utility/mc_test_steps:<step>`),
            the test utilities and the step files' own deps.
        data: Extra runfiles (fixture assets). The DS fonts are always added.
        language_version: The package's language version.
        size: Test size.
        shard_count: Optional shard count.
        tags: Extra test tags; `bdd` is always added.
        **kwargs: Passed to `flutter_test`.
    """
    if name != "bdd_test":
        fail(("mc_bdd_tests(name = %r): the target must be named \"bdd_test\": " +
              "tool/gen.sh writes the suite main for :bdd_test only.") % name)
    if not features:
        fail("mc_bdd_tests(name = %r): `features` is empty; a package without " % name +
             "`.feature` files has no BDD test target.")
    generated = []
    for feature in features:
        if not feature.startswith("test/feature/") or "/" in feature[len("test/feature/"):] or \
           not feature.endswith(".feature"):
            fail(("mc_bdd_tests: %s is not a .feature file directly under test/feature/, " +
                  "the only place tool/gen.sh generates tests from.") % feature)
        generated.append(feature[:-len(".feature")] + "_test.dart")
    if setup and not setup.startswith("test/feature/"):
        fail(("mc_bdd_tests: setup %s is not under test/feature/; tool/gen.sh's suite " +
              "main imports the setup from there.") % setup)
    main = "test/feature/bdd_test_main.dart"
    committed = native.glob(generated + [main], allow_empty = True)
    missing = [f for f in generated + [main] if f not in committed]
    if missing:
        fail(("mc_bdd_tests(name = %r): %s not generated; run tool/gen.sh " +
              "for this package and commit the result (ADR-0019).") % (name, ", ".join(missing)))

    flutter_test(
        name = name,
        size = size,
        shard_count = shard_count,
        srcs = generated + steps + ([setup] if setup and setup not in steps else []),
        main = main,
        package_name = package_name,
        language_version = language_version,
        data = ["//utility/mc_ds_theme:fonts"] + data,
        # T-0098 (rules_flutter >= 0.51.0, upstream #214, our U-0010 / #196): no implicit `test/` fixtures.
        # In a project's package `flutter_test` adds every non-Dart file under `test/` to `data` (the
        # `.feature` files, and the golden PNGs of the exemplars): read by no suite, they re-ran it on every
        # edit. A suite that reads a file names it in `data` above.
        test_data = kwargs.pop("test_data", False),
        # The suite entry file is not formatter-stable (it is the retired
        # bdd_suite_main's bytes, F-0086); tool/checks/lib/format_gate.sh
        # checks the hand-written step files.
        tags = ["bdd", "no-dart-format"] + tags,
        # T-0094 OPT 3: no step library or test utilities here. The suite
        # depends on the steps and utilities its files import, each its own
        # target, so an edit to one step re-runs only the suites that use it;
        # `deps` lists them (mcgen buildgen derives them from the imports).
        deps = [
            lib,
            "@pub_deps//:flutter",
            "@pub_deps//:flutter_test",
        ] + deps,
        **kwargs
    )
