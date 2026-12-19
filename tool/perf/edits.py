"""Edit set, lite (T-0082; stands in for P2-10's `tool/edits` corpus until it exists).

Every edit is a reversible, scripted change to a real file. `apply(edit, k)` writes variant `k` computed
from the recorded pre-image (never from the current bytes), so variants never accumulate and each
repeat of a cell gets content no earlier repeat had (KD-8: no action-cache hits across repeats).
`revert(edit)` writes the pre-image back and checks its SHA-256.

T-0089: generated code is committed (ADR-0019), so an edit to a generator input (E07 freezed field,
E09 ARB string, E13 `.feature`) applies the source edit **and** runs `tool/gen.sh <package>` in the
tree it edits. The regeneration is timed on its own (`Editor.last_regen`), never inside the build.
Every file the regeneration changes or creates gets a pre-image too, so a revert restores the
generated files byte for byte (a created file is deleted).

The expected rebuilt sets follow plan 02 §6.3. They are written down here, before anything is measured,
as terms `(group, query)`: a mnemonic group and a `bazel query` expression for the labels. `resolve`
expands them into (mnemonic, label) pairs, intersected with the pairs that exist in the build kind's
action graph (`aquery`), so a term never asks for an action that cannot exist.

Run as `python3 -I tool/perf/edits.py list | apply ID K | revert ID | revert-all | verify-reversible
| verify-regen ROOT`. `apply` edits this checkout (and regenerates in it); `verify-regen` runs only on
another tree (a private clone).
"""
import hashlib
import json
import os
import struct
import subprocess
import sys
import time
import zlib

REPO = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
STATE_NAME = ".mc-perf-edits.json"  # pre-images live in the runner's out dir, never in the tree

# --- mnemonic groups (plan 02 §6.2, mapped to the mnemonics the pinned rules emit) ---------------
# T-0089: the bounds of a tree with committed generated code (ADR-0019) on the old pins (rules_dart
# v0.28.3, rules_flutter v0.30.2): no codegen mnemonic, no FlutterGenL10n, no DartFix in the graph.
# With P-132 (b)'s corrections:
#  - an import check or a format reads only its own target's sources, so neither is ever expected
#    of a dependent;
#  - FlutterExtractLibraryTags has one constant output for every test: hi only;
#  - FlutterIOSDebugAssets has no kernel input: expected for asset edits only;
#  - a test that never reaches the edited library keeps its link (the linker reads only the modules
#    it uses), so links and runs of t(X) are hi; lo names the tests known to reach X, plus the tests
#    that list the edited file directly (their inputs change).
RULES = "old-pins-committed-codegen"  # the rules generation these bounds are written for
BOUNDS_VERSION = 4  # 1-2: T-0082 (codegen in Bazel); 3: T-0089 (committed generated code);
# 4: T-0089 step 0, the corrections the new pins showed (E02, E11, E13, DEVPKG; see the edits)
GROUPS = {
    # T-0098 (rules_dart 1.1.0): the *Big twins (a module or package of 2,048+ sources; none here yet) are the
    # same actions in their own worker pools.
    "K": ["DartKernel", "DartKernelBig", "DartAnalyzerSummary",  # read the deps' outlines: dependents can re-run
          "DartAnalyzerSummaryBig"],
    "IC": ["DartImportCheck"],  # own sources only
    "Az": ["DartAnalyze", "DartAnalyzeBig"],  # own sources plus the deps' summaries
    "Fmt": ["DartFormat", "DartFix"],  # own sources only
    "L": ["DartKernelLink"],
    "LT": ["FlutterExtractLibraryTags"],  # one constant output for every test: hi only
    "TR": ["TestRunner"],
    # Old pins: FlutterAssetBundle; new pins (T-0091): FlutterAssets. The new tool actions
    # (DartModuleCompilerKernel/Snapshot, FlutterAssetsToolKernel/Snapshot) build the compilers
    # once, on external labels: never in a first-party rebuilt set.
    "AB": ["FlutterAssetBundle", "FlutterAssets"],
    "SIMLINK": ["DartKernelLink", "BundleApp", "ProcessAndSign"],
    "SIMPKG": ["GenerateCodesigningDossier", "CreateCombinedDossierZip"],
    "CA": ["FlutterIOSDebugAssets", "FlutterIOSCopyAssets"],
    "PKG": ["BundleApp", "ProcessAndSign"],
    "DEV": ["FlutterKernelCompile"],  # the whole-program kernel
    "AOT": ["FlutterAotMacho", "FlutterIOSRetagDylib"],  # gen_snapshot: only when the dill changes
    # New pins: FlutterAssets runs const_finder on the AOT dill (the old FlutterConstFinder's job),
    # so it re-runs when the dill changes: hi, as FlutterConstFinder is.
    "DEVPKG": ["FlutterConstFinder", "FlutterIOSCopyAssets", "FlutterAssets"],
}

# T-0098: mnemonics a group may run but never must, added to its hi set only. DartOutlineStable (rules_dart
# 0.40 to 0.45; gone in 1.x) copies a recompiled module's `.koutline.raw` to `.koutline`: it runs where K
# recompiles a module and is an action-cache hit when the outline is unchanged (a body edit). Kept so a tree on
# the old rules (the A arm of T-0098's timed A/B) is still classified.
HI_ONLY = {"K": ["DartOutlineStable"]}

# Build kind -> plan 02 config. B4 (lint) builds //... with the analyze groups: `test` minus TR.
CONFIG_OF = {"B1": "sim", "B2": "device", "B3": "test", "B4": "lint"}

APP = "//app/mini_client:mini_client_app"
APP_IOS = "//app/mini_client:mini_client_ios"
APP_FW = "//app/mini_client:__mini_client_ios_app_framework"
APP_LABELS = "set(%s %s %s)" % (APP, APP_IOS, APP_FW)

F_DIR = "feature/trivia/trivia_quiz"
F_PKG = "//" + F_DIR  # largest_leaf_feature: most lib LOC, only the app depends on it
F = F_PKG + ":trivia_quiz"
F_BDD = F_PKG + ":bdd_test"  # runs the flow: reaches every library of F
F_CONTRACT = F_PKG + ":contract_test"  # the DTOs against the fixture JSON
U = "//utility/mc_prelude:mc_prelude"  # hottest_utility stand-in (P2 names mc_prelude for E03/E04)
U_TESTS = "tests(//utility/mc_prelude:*)"  # mc_prelude's own tests: they reach Result


def owners(src):
    """Non-test rules that list `src` directly (libraries, staging libraries)."""
    return "rdeps(//..., %s, 1) except tests(//...) except %s" % (src, src)


def tests_of(x):
    """t(X): every test whose closure contains X (P2's 'tests in packages X' read transitively)."""
    return "tests(rdeps(//..., %s))" % x


def direct_tests(src):
    """Tests that list `src` directly (srcs or data): their inputs change, so they always re-run."""
    return "tests(rdeps(//..., %s, 1))" % src


def d1(x):
    """D1(X): direct dependents of X, tests included."""
    return "rdeps(//..., %s, 1) except %s" % (x, x)


def r(x):
    return "rdeps(//..., %s)" % x


def fsrc(rel):
    """The label of a file of F (committed generated files are sources like any other)."""
    return F_PKG + ":" + rel


class Insert:
    """Insert `text` (with `{k}` replaced by the variant) right after the unique `anchor`."""

    def __init__(self, anchor, text):
        self.anchor = anchor
        self.text = text

    def apply(self, data, k):
        s = data.decode("utf-8")
        n = s.count(self.anchor)
        if n != 1:
            raise ValueError("anchor occurs %d times (want 1): %r" % (n, self.anchor[:60]))
        i = s.index(self.anchor) + len(self.anchor)
        return (s[:i] + self.text.replace("{k}", str(k)) + s[i:]).encode("utf-8")


class Replace:
    """Replace the unique `old` with `new` (with `{k}` replaced)."""

    def __init__(self, old, new):
        self.old = old
        self.new = new

    def apply(self, data, k):
        s = data.decode("utf-8")
        n = s.count(self.old)
        if n != 1:
            raise ValueError("text occurs %d times (want 1): %r" % (n, self.old[:60]))
        return s.replace(self.old, self.new.replace("{k}", str(k))).encode("utf-8")


class Append:
    def __init__(self, text):
        self.text = text

    def apply(self, data, k):
        s = data.decode("utf-8")
        if not s.endswith("\n"):
            s += "\n"
        return (s + self.text.replace("{k}", str(k))).encode("utf-8")


def png_chunk(kind, payload):
    return struct.pack(">I", len(payload)) + kind + payload + struct.pack(
        ">I", zlib.crc32(kind + payload) & 0xFFFFFFFF)


class PngText:
    """A byte-level asset change: a `tEXt` chunk before IEND. The decoded pixels stay identical, so
    goldens that draw the image stay green, while Bazel sees a new digest exactly as for a pixel edit."""

    def apply(self, data, k):
        if data[:8] != b"\x89PNG\r\n\x1a\n":
            raise ValueError("not a PNG")
        iend = data.rfind(b"IEND")
        if iend < 4:
            raise ValueError("no IEND chunk")
        start = iend - 4  # the IEND chunk's length field
        return data[:start] + png_chunk(b"tEXt", b"Comment\x00mc-perf E11 v%d" % k) + data[start:]


class Edit:
    def __init__(self, eid, desc, path, transforms, builds, expected, probe="", regen=(),
                 moved_from=(), fails=()):
        self.id = eid
        # T-0097: build kinds whose build this edit makes fail by design (E31 introduces a lint,
        # so the lint build exits 1); the runner requires that exit code instead of 0.
        self.fails = tuple(fails)
        self.desc = desc
        self.path = path  # repo-relative
        # T-0094 OPT 3: where the file was before a move, so a tree from before the move is edited
        # at the old path (`path_in`).
        self.moved_from = tuple(moved_from)
        self.transforms = transforms
        self.builds = builds
        self.expected = expected  # config -> {"lo": [(group, query)], "hi": [...]}
        self.probe = probe
        # T-0089: package dirs whose committed generated code this edit's input feeds; the Editor
        # runs `tool/gen.sh` on them after writing the source (ADR-0019).
        self.regen = tuple(regen)

    def path_in(self, root):
        """The edited file's path in the tree at `root`: `path`, or the first `moved_from` path the
        tree has when it predates the move."""
        if self.moved_from and not os.path.lexists(os.path.join(root, self.path)):
            for old in self.moved_from:
                if os.path.lexists(os.path.join(root, old)):
                    return old
        return self.path

    def render(self, pre, k):
        if k < 1:
            raise ValueError("variants start at 1 (0 is the pre-image)")
        data = pre
        for t in self.transforms:
            data = t.apply(data, k)
        return data


def _lint(test_cfg):
    """B4 builds //... with the analyze output groups: the `test` set without test runs."""
    return {b: [t for t in test_cfg[b] if t[0] != "TR"] for b in ("lo", "hi")}


def _own(src):
    """What a change to `src` always re-runs in its owners (test config): kernel and summary,
    import check, analysis and format (a `no-dart-format` target has no format action; the aquery
    intersection drops it)."""
    o = owners(src)
    return [("K", o), ("IC", o), ("Az", o), ("Fmt", o)]


def _runs(*labels_exprs):
    """Link and run of the given tests (a query each)."""
    out = []
    for x in labels_exprs:
        out += [("L", x), ("TR", x)]
    return out


def _t_hi(x):
    return [("L", tests_of(x)), ("LT", tests_of(x)), ("TR", tests_of(x))]


def _corpus():
    E = {}
    # E01: leaf body. A statement in a method body of F's play bloc (P2: a log string in F's bloc; this
    # bloc logs nothing, so an always-true assert stands in). Product mode strips the assert, so in B2
    # the whole-program kernel is cut off before gen_snapshot: E01A measures that path.
    src = fsrc("lib/src/presentation/bloc/trivia_play_bloc.dart")
    lo = _own(src) + _runs(F_BDD) + [("TR", direct_tests(src))]
    test = {"lo": lo, "hi": lo + _t_hi(src)}
    sim = {"lo": [("K", owners(src)), ("IC", owners(src)), ("SIMLINK", APP_LABELS)],
           "hi": [("K", owners(src)), ("IC", owners(src)), ("SIMLINK", APP_LABELS),
                  ("SIMPKG", APP_LABELS)]}
    dev_cut = {"lo": [("IC", owners(src)), ("DEV", APP_LABELS)],
               "hi": [("K", owners(src)), ("IC", owners(src)), ("DEV", APP_LABELS),
                      ("DEVPKG", APP_LABELS)]}
    E["E01"] = Edit(
        "E01", "leaf body", F_DIR + "/lib/src/presentation/bloc/trivia_play_bloc.dart",
        [Replace("    _due?.cancel();\n    return super.close();\n",
                 "    _due?.cancel();\n    assert('mc-perf E01 v{k}'.isNotEmpty);\n"
                 "    return super.close();\n")],
        ["B1", "B2", "B3", "B4"],
        {"test": test, "lint": _lint(test), "sim": sim, "device": dev_cut},
        probe="H-CUTOFF")

    # E01A (T-0089, P-132 c): leaf body that survives AOT. A branch the compiler cannot fold
    # (identityHashCode is never negative, but only at run time), with a string per variant, in the
    # bloc's close(), which the app reaches. The dill and the snapshot change, so gen_snapshot runs.
    dev_aot = {"lo": [("IC", owners(src)), ("DEV", APP_LABELS), ("AOT", APP_LABELS)],
               "hi": [("K", owners(src)), ("IC", owners(src)), ("DEV", APP_LABELS),
                      ("AOT", APP_LABELS), ("DEVPKG", APP_LABELS)]}
    E["E01A"] = Edit(
        "E01A", "leaf body, AOT", F_DIR + "/lib/src/presentation/bloc/trivia_play_bloc.dart",
        [Replace("    _due?.cancel();\n    return super.close();\n",
                 "    _due?.cancel();\n    if (identityHashCode(this) == -{k}) {\n"
                 "      throw StateError('mc-perf E01A v{k}');\n    }\n"
                 "    return super.close();\n")],
        ["B1", "B2"],
        {"sim": sim, "device": dev_aot},
        probe="gen_snapshot on a body edit")

    # E02: leaf API. An optional named parameter with a default on F's exported flow constructor.
    src = fsrc("lib/src/flow/trivia_quiz_flow.dart")
    # Bounds v4: a dependent that does not use the new parameter keeps its kernel (unused inputs;
    # the new pins cut //app/wiring/chronicle_wiring:generated_routes_test), as E04 does: K of D1
    # is hi.
    lo = _own(src) + [("Az", d1(F))] + _runs(F_BDD) + [("TR", direct_tests(src))]
    hi = lo + [("K", d1(F)), ("K", r(F)), ("Az", r(F))] + _t_hi(F)
    test = {"lo": lo, "hi": hi}
    E["E02"] = Edit(
        "E02", "leaf API", F_DIR + "/lib/src/flow/trivia_quiz_flow.dart",
        [Insert("    this.seed,\n", "    this.mcPerfV{k} = 0,\n"),
         Insert("  final TriviaQuizNavigator navigator;\n",
                "\n  /// mc-perf E02 variant {k}.\n  final int mcPerfV{k};\n")],
        ["B1", "B3", "B4"],
        {"test": test, "lint": _lint(test),
         "sim": {"lo": [("K", owners(src)), ("IC", owners(src)), ("K", d1(F)), ("SIMLINK", APP_LABELS)],
                 "hi": [("K", r(F)), ("IC", owners(src)), ("SIMLINK", APP_LABELS),
                        ("SIMPKG", APP_LABELS)]}},
        probe="outline change, one hop")

    # E03: core-utility body. A statement in mc_prelude's Result.fromAsync.
    src = "//utility/mc_prelude:lib/src/result.dart"
    lo = _own(src) + _runs(U_TESTS)
    test = {"lo": lo, "hi": lo + _t_hi(U)}
    sim_u = {"lo": [("K", owners(src)), ("IC", owners(src)), ("SIMLINK", APP_LABELS)],
             "hi": [("K", owners(src)), ("IC", owners(src)), ("SIMLINK", APP_LABELS),
                    ("SIMPKG", APP_LABELS)]}
    E["E03"] = Edit(
        "E03", "core body", "utility/mc_prelude/lib/src/result.dart",
        [Insert("    Future<T> Function() func,\n  ) async {\n",
                "    assert('mc-perf E03 v{k}'.isNotEmpty);\n")],
        ["B1", "B2", "B3", "B4"],
        {"test": test, "lint": _lint(test), "sim": sim_u,
         "device": {"lo": [("IC", owners(src)), ("DEV", APP_LABELS)],
                    "hi": [("K", owners(src)), ("IC", owners(src)), ("DEV", APP_LABELS),
                           ("DEVPKG", APP_LABELS)]}},
        probe="H-CUTOFF, H-TESTLINK")

    # E03A (T-0089, P-132 c): core body that survives AOT (as E01A), in Success.fold, which every
    # feature calls. Not in Result.fromAsync: nothing in the app calls it, so TFA drops it and the
    # dill does not change (the first version of E03A, seen in the counts smoke of 2026-12-04).
    E["E03A"] = Edit(
        "E03A", "core body, AOT", "utility/mc_prelude/lib/src/result.dart",
        [Replace("  B fold<B>(B Function(S s) ifSuccess, B Function(F f) ifFailure) =>\n"
                 "      ifSuccess(_s);\n",
                 "  B fold<B>(B Function(S s) ifSuccess, B Function(F f) ifFailure) {\n"
                 "    if (identityHashCode(this) == -{k}) {\n"
                 "      throw StateError('mc-perf E03A v{k}');\n    }\n"
                 "    return ifSuccess(_s);\n  }\n")],
        ["B1", "B2"],
        {"sim": sim_u,
         "device": {"lo": [("IC", owners(src)), ("DEV", APP_LABELS), ("AOT", APP_LABELS)],
                    "hi": [("K", owners(src)), ("IC", owners(src)), ("DEV", APP_LABELS),
                           ("AOT", APP_LABELS), ("DEVPKG", APP_LABELS)]}},
        probe="gen_snapshot on a core body edit")

    # E04: core-utility API. A new public method on Result (P2: `Result.tap`). A dependent that does
    # not use Result keeps its kernel (unused_inputs_list), so dependents are hi.
    lo = _own(src) + _runs(U_TESTS)
    hi = lo + [("K", r(U)), ("Az", r(U))] + _t_hi(U)
    test = {"lo": lo, "hi": hi}
    E["E04"] = Edit(
        "E04", "core API", "utility/mc_prelude/lib/src/result.dart",
        [Insert("  const Result._();\n",
                "\n  /// mc-perf E04 variant {k}: [f] sees the success value; returns this.\n"
                "  Result<S, F> mcPerfTap{k}(void Function(S s) f) {\n"
                "    forEach(f);\n"
                "    return this;\n"
                "  }\n")],
        ["B1", "B2", "B3", "B4"],
        {"test": test, "lint": _lint(test),
         "sim": {"lo": [("K", owners(src)), ("IC", owners(src)), ("SIMLINK", APP_LABELS)],
                 "hi": [("K", r(U)), ("IC", owners(src)), ("SIMLINK", APP_LABELS),
                        ("SIMPKG", APP_LABELS)]},
         "device": {"lo": [("IC", owners(src)), ("DEV", APP_LABELS)],
                    "hi": [("K", r(U)), ("IC", owners(src)), ("DEV", APP_LABELS), ("AOT", APP_LABELS),
                           ("DEVPKG", APP_LABELS)]}},
        probe="API fan-out, unused_inputs_list")

    # E07: freezed field, regenerated. A nullable field with @JsonKey on F's QuestionDto
    # (includeIfNull: false, so the contract round-trip stays byte-identical); tool/gen.sh rewrites
    # trivia_dto.freezed.dart and trivia_dto.g.dart, which the library lists as plain sources.
    src = fsrc("lib/src/domain/model/trivia_dto.dart")
    gen = "set(%s %s %s)" % (src, fsrc("lib/src/domain/model/trivia_dto.freezed.dart"),
                             fsrc("lib/src/domain/model/trivia_dto.g.dart"))
    lo = _own(gen) + _runs(F_CONTRACT) + [("TR", direct_tests(src))]
    hi = lo + [("K", d1(F)), ("Az", d1(F)), ("K", r(F)), ("Az", r(F))] + _t_hi(F)
    test = {"lo": lo, "hi": hi}
    E["E07"] = Edit(
        "E07", "freezed field", F_DIR + "/lib/src/domain/model/trivia_dto.dart",
        [Replace("    int? comicId,\n  }) = _QuestionDto;\n",
                 "    int? comicId,\n    @JsonKey(name: 'mcPerfV{k}') String? mcPerfV{k},\n"
                 "  }) = _QuestionDto;\n")],
        ["B1", "B2", "B3", "B4"],
        {"test": test, "lint": _lint(test),
         "sim": {"lo": [("K", owners(gen)), ("IC", owners(gen)), ("SIMLINK", APP_LABELS)],
                 "hi": [("K", owners(gen)), ("IC", owners(gen)), ("K", r(F)), ("SIMLINK", APP_LABELS),
                        ("SIMPKG", APP_LABELS)]},
         "device": {"lo": [("IC", owners(gen)), ("DEV", APP_LABELS)],
                    "hi": [("K", owners(gen)), ("IC", owners(gen)), ("K", r(F)), ("DEV", APP_LABELS),
                           ("AOT", APP_LABELS), ("DEVPKG", APP_LABELS)]}},
        probe="H-CODEGEN-COST, regeneration cost", regen=[F_DIR])

    # E09: l10n string, regenerated. The `en` value of an existing key that no test asserts. The ARB
    # is not a library source: tool/gen.sh rewrites trivia_quiz_l10n_en.dart, which is; the ARB is
    # data of the workspace l10n gate test.
    arb = fsrc("lib/src/l10n/trivia_quiz_en.arb")
    gen = fsrc("lib/src/l10n/trivia_quiz_l10n_en.dart")
    lo = _own(gen) + _runs(F_BDD) + [("TR", tests_of(arb))]
    test = {"lo": lo, "hi": lo + _t_hi(gen)}
    E["E09"] = Edit(
        "E09", "l10n string", F_DIR + "/lib/src/l10n/trivia_quiz_en.arb",
        [Replace('"triviaQuitMessage": "Your answers so far will be lost.",',
                 '"triviaQuitMessage": "Your answers so far will be lost (v{k}).",')],
        ["B1", "B2", "B3"],
        {"test": test,
         "sim": {"lo": [("K", owners(gen)), ("IC", owners(gen)), ("SIMLINK", APP_LABELS)],
                 "hi": [("K", owners(gen)), ("IC", owners(gen)), ("SIMLINK", APP_LABELS),
                        ("SIMPKG", APP_LABELS)]},
         "device": {"lo": [("IC", owners(gen)), ("DEV", APP_LABELS)],
                    "hi": [("K", owners(gen)), ("IC", owners(gen)), ("DEV", APP_LABELS),
                           ("AOT", APP_LABELS), ("DEVPKG", APP_LABELS)]}},
        probe="regenerated l10n, cutoff", regen=[F_DIR])

    # E11: asset. A byte change in a placeholder PNG of mc_fixtures_media (features carry no assets).
    src = "//utility/mc_fixtures_media:assets/characters/023.png"
    # Bounds v4: under the new pins a test bundles assets from its pubspec and `data`, not from
    # its library closure, so lo is the tests that list the asset filegroup directly; t(X) is hi.
    media = direct_tests("//utility/mc_fixtures_media:asset_files")
    test = {"lo": [("AB", media), ("TR", media)],
            "hi": [("AB", r(src)), ("AB", tests_of(src)), ("TR", tests_of(src))]}
    E["E11"] = Edit(
        "E11", "asset", "utility/mc_fixtures_media/assets/characters/023.png", [PngText()],
        ["B1", "B2", "B3"],
        {"test": test,
         "sim": {"lo": [("AB", APP), ("CA", APP_FW), ("PKG", APP_IOS)],
                 "hi": [("AB", r(src)), ("CA", APP_FW), ("PKG", APP_IOS), ("SIMPKG", APP_IOS)]},
         "device": {"lo": [("AB", APP), ("CA", APP_FW)],
                    "hi": [("AB", r(src)), ("CA", APP_FW)]}},
        probe="asset precision")

    # E13: BDD scenario, regenerated. A new scenario in F's timer feature that reuses existing steps;
    # tool/gen.sh rewrites test/feature/trivia_quiz_timer_test.dart, a source of :bdd_test. The
    # `.feature` is no Bazel input on the old pins; on the new ones it is test data (below).
    gen = fsrc("test/feature/trivia_quiz_timer_test.dart")
    lo = [("K", F_BDD), ("IC", F_BDD), ("L", F_BDD), ("TR", F_BDD)]
    # Bounds v4: the new pins give a test its package's test/ files as data (plan 06 delta 6), so
    # every test of F re-runs, since it has the edited `.feature` among its runfiles: hi. On the old pins
    # the `.feature` is no target at all (resolve records the term as absent there), and only
    # :bdd_test runs.
    feature = fsrc("test/feature/trivia_quiz_timer.feature")
    test = {"lo": lo, "hi": lo + [("Az", F_BDD), ("Fmt", F_BDD), ("LT", F_BDD),
                                  ("TR", tests_of(gen)), ("TR", tests_of(feature))]}
    E["E13"] = Edit(
        "E13", "BDD scenario", F_DIR + "/test/feature/trivia_quiz_timer.feature",
        [Append("\n  @T-0064-AC4\n"
                "  Scenario: Without reduce motion the countdown is a ring (mc-perf v{k})\n"
                "    When I open the round {'all'} {'easy'} of seed {42}\n"
                "    Then the countdown is a ring around the number\n")],
        ["B3", "B4"],
        {"test": test, "lint": _lint(test)},
        probe="BDD shim granularity", regen=[F_DIR])
    _t0094(E)
    _t0097(E)
    return E


def _t0097(E):
    """T-0097 (question 2): the edits B4 lacked: one test file, and one edit that introduces a lint.
    Both are also edits of the stock analyzer's series (run_matrix.STOCK_EDITS)."""
    # E30: a test file's body. The engine's unit test (`:engine_test`, a pure-Dart test of the
    # engine library): its own kernel, analysis and format re-run, nothing else depends on it.
    # Its import check and format are not written as terms: P-132 (b)'s form for them names the
    # non-test owners of a file, and a test file has none (no bounds file holds E30).
    src = fsrc("test/unit/trivia_engine_test.dart")
    own_test = direct_tests(src)
    lo = [("K", own_test), ("Az", own_test), ("L", own_test), ("TR", own_test)]
    test = {"lo": lo, "hi": lo + [("LT", own_test)]}
    E["E30"] = Edit(
        "E30", "test file body", F_DIR + "/test/unit/trivia_engine_test.dart",
        [Insert("void main() {\n", "  assert('mc-perf E30 v{k}'.isNotEmpty);\n")],
        ["B3", "B4"], {"test": test, "lint": _lint(test)}, probe="a test edit re-checks one target")
    # E31: E01's place, with one info-level lint (`unnecessary_parenthesis`) in the statement. The
    # lint build fails on it (any diagnostic fails, down to an info): its builds exit 1 by design.
    src = fsrc("lib/src/presentation/bloc/trivia_play_bloc.dart")
    lint = {"lo": _own(src), "hi": _own(src)}
    E["E31"] = Edit(
        "E31", "introduces a lint", F_DIR + "/lib/src/presentation/bloc/trivia_play_bloc.dart",
        [Replace("    _due?.cancel();\n    return super.close();\n",
                 "    _due?.cancel();\n    assert(('mc-perf E31 v{k}').isNotEmpty);\n"
                 "    return super.close();\n")],
        ["B4"], {"lint": lint}, probe="a failing lint build after one edit", fails=["B4"])


# T-0097: what arm A (`--output_groups=dart_analyze,dart_format`, i.e. `--config=analyze`) does not run of B4.
NOT_UNDER_ANALYZE = ("DartKernel", "DartKernelBig", "DartOutlineStable", "DartKernelLink",
                     "FlutterExtractLibraryTags", "TestRunner")


def analyze_only(bounds):
    """B4's resolved bounds ({"lo": [[m, l]…], "hi": …}) without the kernel, link, tag and test pairs: the
    bounds of the checks-only build (arm A)."""
    return {k: [p for p in v if p[0] not in NOT_UNDER_ANALYZE] for k, v in bounds.items() if k in ("lo", "hi")}


def expected_exit(edit, build):
    """The exit code a build of kind `build` must have with `edit` applied: 1 (Bazel's build
    failure) when the edit breaks that build by design (E31 in B4), else 0."""
    return 1 if build in getattr(edit, "fails", ()) else 0


def _test_only(src, lo_extra=()):
    """Test-config bounds for the T-0094 edits: the owners' own actions and the tests listing the
    file (lo), every test whose closure contains it (hi). These edits are judged against the floor
    and ideal baselines of tool/perf/edit_baselines.py, not against K4 bounds files."""
    lo = _own(src) + [("TR", direct_tests(src))] + list(lo_extra)
    return {"test": {"lo": lo, "hi": lo + _t_hi(src)}}


def _t0094(E):
    """T-0094 step 1: the edit matrix of the test-speed brief, beyond E01 to E13 (B3 only)."""
    # E20 / E21: a mid-level utility's body and API (mc_paging: ~170 tests, between the leaves and
    # mc_prelude).
    src = "//utility/mc_paging:lib/src/paging_controller.dart"
    E["E20"] = Edit(
        "E20", "mid body", "utility/mc_paging/lib/src/paging_controller.dart",
        [Replace("    _disposed = true;\n    _generation++;\n",
                 "    _disposed = true;\n    assert('mc-perf E20 v{k}'.isNotEmpty);\n    _generation++;\n")],
        ["B3"], _test_only(src), probe="cut-off one level down")
    E["E21"] = Edit(
        "E21", "mid API", "utility/mc_paging/lib/src/paging_controller.dart",
        [Insert("  PagedState<T> get state => _state;\n",
                "\n  /// mc-perf E21 variant {k}.\n  int get mcPerfV{k} => _generation;\n")],
        ["B3"], _test_only(src), probe="API fan-out one level down")
    # E22: a fixture data file. The fixture data are Dart (generated per domain); a trailing
    # comment changes the file and nothing it computes, so it measures the floor and the cut-off.
    src = "//utility/mc_fixtures_identity:lib/src/generated/generated.dart"
    E["E22"] = Edit(
        "E22", "fixture data", "utility/mc_fixtures_identity/lib/src/generated/generated.dart",
        [Append("// mc-perf E22 v{k}\n")], ["B3"], _test_only(src), probe="fixture fan-out")
    # E23: a test utility (mc_test_utils, linked by ~230 tests).
    src = "//utility/mc_test_utils:lib/test_flags.dart"
    E["E23"] = Edit(
        "E23", "test utility", "utility/mc_test_utils/lib/test_flags.dart",
        [Insert("  void set(String key, Object? raw) {\n",
                "    assert('mc-perf E23 v{k}'.isNotEmpty);\n")],
        ["B3"], _test_only(src), probe="test-utility fan-out",
        moved_from=["utility/mc_test_utils/lib/src/test_flags.dart"])
    # E24: one BDD step (mc_test_steps, every BDD suite).
    # T-0094 OPT 3 moved the steps out of lib/src/ (moved_from: the trees before it).
    src = "//utility/mc_test_steps:lib/interaction/i_cancel_the_dialog.dart"
    E["E24"] = Edit(
        "E24", "test step", "utility/mc_test_steps/lib/interaction/i_cancel_the_dialog.dart",
        [Insert("Future<void> iCancelTheDialog(WidgetTester tester) async {\n",
                "  assert('mc-perf E24 v{k}'.isNotEmpty);\n")],
        ["B3"], _test_only(src), probe="step-library granularity",
        moved_from=["utility/mc_test_steps/lib/src/interaction/i_cancel_the_dialog.dart"])
    # E25: a wiring package's body (universe_wiring: a navigator).
    src = "//app/wiring/universe_wiring:lib/src/navigators/characters_list_navigator_impl.dart"
    E["E25"] = Edit(
        "E25", "wiring body", "app/wiring/universe_wiring/lib/src/navigators/"
                              "characters_list_navigator_impl.dart",
        [Insert("  void openCharacter(CharacterId id) {\n",
                "    assert('mc-perf E25 v{k}'.isNotEmpty);\n")],
        ["B3"], _test_only(src), probe="wiring fan-out")
    # E26: a BUILD file (a comment): analysis only; no action key should change.
    E["E26"] = Edit(
        "E26", "BUILD file", F_DIR + "/BUILD.bazel", [Append("# mc-perf E26 v{k}\n")], ["B3"],
        {"test": {"lo": [("TR", direct_tests(fsrc("BUILD.bazel")))], "hi": [("TR", tests_of(F))]}},
        probe="re-analysis only")
    _t0094_opt3(E)


def _t0094_opt3(E):
    """T-0094 OPT 3: one body edit per seam the split separates (B3 only). E23 (test_flags, part of
    the session) and E24 (a rarely used step) are step 1's; these add the DI test container, the
    golden harness and the most used step."""
    # E27: the DI test container (mc_test_utils' heaviest file: 15 dependencies).
    src = "//utility/mc_test_utils:lib/test_container.dart"
    E["E27"] = Edit(
        "E27", "test container", "utility/mc_test_utils/lib/test_container.dart",
        [Insert("    List<ExternalDouble<Object>> externals = const [],\n  }) async {\n",
                "    assert('mc-perf E27 v{k}'.isNotEmpty);\n")],
        ["B3"], _test_only(src), probe="test-container fan-out",
        moved_from=["utility/mc_test_utils/lib/src/test_container.dart"])
    # E28: the golden harness.
    src = "//utility/mc_test_utils:lib/golden.dart"
    E["E28"] = Edit(
        "E28", "golden harness", "utility/mc_test_utils/lib/golden.dart",
        [Insert("void mcSetSurface(WidgetTester tester, double width, double height) {\n",
                "  assert('mc-perf E28 v{k}'.isNotEmpty);\n")],
        ["B3"], _test_only(src), probe="golden-harness fan-out",
        moved_from=["utility/mc_test_utils/lib/src/golden.dart"])
    # E29: the most used step (`the backend serves`, 80 packages).
    src = "//utility/mc_test_steps:lib/backend/the_backend_serves.dart"
    E["E29"] = Edit(
        "E29", "common step", "utility/mc_test_steps/lib/backend/the_backend_serves.dart",
        [Replace("String set) async =>\n    McTestSession.current.backend.useFixtureSet(set);\n",
                 "String set) async {\n  assert('mc-perf E29 v{k}'.isNotEmpty);\n"
                 "  McTestSession.current.backend.useFixtureSet(set);\n}\n")],
        ["B3"], _test_only(src), probe="step-library granularity, common step",
        moved_from=["utility/mc_test_steps/lib/src/backend/the_backend_serves.dart"])


EDITS = _corpus()
# E16 is a control, not a file edit: apply E01, build, revert, build with a private disk cache; the
# second build must execute 0 actions (all cache hits). See run_matrix.py.
CONTROL_E16 = {"edit": "E01", "builds": ["B1", "B3"]}


# --- apply / revert ------------------------------------------------------------------------------
def sha(data):
    return hashlib.sha256(data).hexdigest()


class RegenFailed(RuntimeError):
    pass


SKIP_DIRS = (".dart_tool", "build", ".fvm")


def package_files(root, pkg):
    """{repo-relative path: bytes} of the regular files under `pkg` (symlinks, .dart_tool, build
    skipped): the snapshot a regeneration is diffed against."""
    out = {}
    base = os.path.join(root, pkg)
    for dp, dns, fns in os.walk(base):
        dns[:] = [d for d in dns if d not in SKIP_DIRS and not d.startswith("bazel-")]
        for fn in fns:
            p = os.path.join(dp, fn)
            if os.path.islink(p) or not os.path.isfile(p):
                continue
            with open(p, "rb") as f:
                out[os.path.relpath(p, root)] = f.read()
    return out


def run_gen(root, pkgs, check=False):
    """`tool/gen.sh [--check] <pkg>…` in `root`. Returns {exit, s, tail}; `s` is its own wall time."""
    argv = [os.path.join(root, "tool", "gen.sh")] + (["--check"] if check else []) + list(pkgs)
    t0 = time.perf_counter()
    p = subprocess.run(argv, cwd=root, capture_output=True, text=True, timeout=1800)
    return {"exit": p.returncode, "s": round(time.perf_counter() - t0, 3),
            "tail": ((p.stdout or "") + (p.stderr or ""))[-1500:]}


class Editor:
    """Applies variants and reverts. The pre-image of every touched file is kept in memory and, if a
    `state_path` is given, on disk, so a crashed run can still be reverted (`revert-all`).

    `regen`: run `tool/gen.sh` for an edit's packages after writing it. None (the default) means "if
    the tree has tool/gen.sh", so a real checkout or clone always regenerates; `gen_fn(root, pkgs)`
    replaces the generator (tests). A pre-image of None means the file did not exist: a revert
    deletes it."""

    def __init__(self, root=REPO, state_path=None, regen=None, gen_fn=None):
        self.root = root
        self.state_path = state_path
        self.pre = {}  # rel path -> bytes, or None for a file the regeneration created
        self.applied = {}  # rel path -> (edit id, variant)
        self.owned = {}  # edit id -> generated paths its regenerations changed
        self.regen = os.path.exists(os.path.join(root, "tool", "gen.sh")) if regen is None else regen
        self.gen_fn = gen_fn or run_gen
        self.last_regen = None
        if state_path and os.path.exists(state_path):
            with open(state_path) as f:
                st = json.load(f)
            for rel, rec in st.get("pre", {}).items():
                self.pre[rel] = None if rec is None else bytes.fromhex(rec)
            self.applied = {k: tuple(v) for k, v in st.get("applied", {}).items()}
            self.owned = {k: list(v) for k, v in st.get("owned", {}).items()}

    @classmethod
    def from_state(cls, state_path, default_root=REPO):
        """The Editor of a state file, on the tree it recorded (a private clone, or the checkout)."""
        with open(state_path) as f:
            root = json.load(f).get("root") or default_root
        if not os.path.isdir(root):  # the clone is gone, and with it every edit
            os.remove(state_path)
            return cls(default_root, None, regen=False)
        return cls(root, state_path, regen=False)

    def _save(self):
        if not self.state_path:
            return
        tmp = self.state_path + ".tmp"
        with open(tmp, "w") as f:
            json.dump({"root": self.root,
                       "pre": {k: (None if v is None else v.hex()) for k, v in self.pre.items()},
                       "applied": self.applied, "owned": self.owned}, f)
        os.replace(tmp, self.state_path)

    def _abs(self, rel):
        return os.path.join(self.root, rel)

    def _regenerate(self, edit, exclude=()):
        """Run the generators for `edit.regen`; give every file they change a pre-image (the bytes
        before this run, or None if it is new) and attribute it to the edit."""
        before = {}
        for pkg in edit.regen:
            before.update(package_files(self.root, pkg))
        res = self.gen_fn(self.root, list(edit.regen))
        after = {}
        for pkg in edit.regen:
            after.update(package_files(self.root, pkg))
        changed = sorted(p for p in set(before) | set(after)
                         if before.get(p) != after.get(p) and p not in exclude)
        own = self.owned.setdefault(edit.id, [])
        for p in changed:
            if p not in self.pre:
                self.pre[p] = before.get(p)
            if p not in own:
                own.append(p)
        self._save()
        self.last_regen = {"s": res.get("s"), "exit": res.get("exit"), "packages": list(edit.regen),
                           "changed": changed}
        if res.get("exit") != 0:
            raise RegenFailed("tool/gen.sh %s exited %s: %s" % (" ".join(edit.regen), res.get("exit"),
                                                                 res.get("tail", "")[-600:]))
        return self.last_regen

    def apply(self, edit, k):
        rel = edit.path_in(self.root)
        if rel not in self.pre:
            with open(self._abs(rel), "rb") as f:
                self.pre[rel] = f.read()
            self._save()
        data = edit.render(self.pre[rel], k)
        if data == self.pre[rel]:
            raise ValueError("%s variant %d does not change %s" % (edit.id, k, rel))
        with open(self._abs(rel), "wb") as f:
            f.write(data)
        self.applied[rel] = (edit.id, k)
        self._save()
        self.last_regen = None
        if edit.regen and self.regen:
            self._regenerate(edit, exclude=(rel,))
        return sha(data)

    def last_regen_rec(self):
        """{"regen": {s, exit, packages, changed}} for the last apply, or {} (no regeneration)."""
        return {"regen": dict(self.last_regen)} if self.last_regen else {}

    def _restore(self, rel):
        pre = self.pre[rel]
        p = self._abs(rel)
        if pre is None:
            if os.path.lexists(p):
                os.remove(p)
        else:
            with open(p, "wb") as f:
                f.write(pre)
            with open(p, "rb") as f:
                if sha(f.read()) != sha(pre):
                    raise RuntimeError("revert of %s is not byte-identical" % rel)
        self.applied.pop(rel, None)
        del self.pre[rel]
        for own in self.owned.values():
            if rel in own:
                own.remove(rel)

    def revert(self, edit_or_path):
        """Restore an edit's file and every generated file its regenerations changed. If another
        applied edit regenerates the same packages, its regeneration runs again, so no generated
        file is left stale for the edits still in place."""
        is_edit = isinstance(edit_or_path, Edit)
        rel = edit_or_path.path_in(self.root) if is_edit else edit_or_path
        if rel not in self.pre:
            return None
        pre = self.pre[rel]
        rels = [rel] + (list(self.owned.get(edit_or_path.id, [])) if is_edit else [])
        for p in rels:
            if p in self.pre:
                self._restore(p)
        if is_edit:
            self.owned.pop(edit_or_path.id, None)
            pkgs = set(edit_or_path.regen)
            for other_rel, (eid, _k) in list(self.applied.items()):
                other = EDITS.get(eid)
                if other is not None and pkgs & set(other.regen) and self.regen:
                    self._regenerate(other, exclude=(other_rel,))
        self._save()
        return sha(pre) if pre is not None else None

    def revert_all(self):
        done = []
        for rel in list(self.pre):
            self._restore(rel)
            done.append(rel)
        self.owned = {}
        if self.state_path and os.path.exists(self.state_path):
            os.remove(self.state_path)
        return done


def tree_hash(root, rels):
    """SHA-256 over (path, content hash) of the given files: the byte-identity check."""
    h = hashlib.sha256()
    for rel in sorted(rels):
        with open(os.path.join(root, rel), "rb") as f:
            h.update(rel.encode() + b"\0" + hashlib.sha256(f.read()).digest())
    return h.hexdigest()


def all_paths(root=REPO):
    """Every edited file's path in the tree at `root` (a moved file at its old path in an older
    tree)."""
    return sorted({e.path_in(root) for e in EDITS.values()})


def regen_packages():
    return sorted({p for e in EDITS.values() for p in e.regen})


def verify_reversible(root=REPO, variants=(1, 2, 3)):
    """Apply every variant of every edit and revert (sources only: no generator runs, so it is safe
    in a checkout); True if every file comes back byte-identical and every variant differs from the
    others. `verify_regen` is the check with the generators."""
    before = tree_hash(root, all_paths(root))
    ed = Editor(root, regen=False)
    problems = []
    try:
        for e in EDITS.values():
            seen = set()
            for k in variants:
                h = ed.apply(e, k)
                if h in seen:
                    problems.append("%s: variant %d repeats an earlier variant" % (e.id, k))
                seen.add(h)
                ed.revert(e)
    finally:
        ed.revert_all()
    after = tree_hash(root, all_paths(root))
    if before != after:
        problems.append("tree hash changed: %s -> %s" % (before, after))
    return problems


def git_status(root):
    """Changed paths per `git status --porcelain`; RuntimeError when git fails (T-0089 review 7:
    an empty answer from a failed git is not a clean tree)."""
    r = subprocess.run(["git", "status", "--porcelain", "--untracked-files=all"], cwd=root,
                       capture_output=True, text=True)
    if r.returncode != 0:
        raise RuntimeError("git status in %s exited %d: %s" % (root, r.returncode,
                                                                (r.stderr or "").strip()[-300:]))
    return [ln for ln in r.stdout.splitlines() if ln.strip()]


def verify_regen(root, variants=(1, 2), gen_fn=None, check_fn=None, log=print):
    """T-0089-AC1 evidence (runs the code generators): in `root` (a private clone, never the
    checkout), for every edit that regenerates, apply each variant, check the package's generated
    code is current (`tool/gen.sh --check`), revert, and check the tree is byte-identical to its
    commit (`git status` empty) and the generated code is current again. Returns the problems."""
    if os.path.realpath(root) == os.path.realpath(REPO):
        raise ValueError("verify-regen edits the tree it runs in: give it a private clone")
    check_fn = check_fn or (lambda rt, pkgs: run_gen(rt, pkgs, check=True))
    problems = []
    if git_status(root):
        return ["the tree is not clean before the check: %s" % git_status(root)[:5]]
    for e in EDITS.values():
        if not e.regen:
            continue
        ed = Editor(root, regen=True, gen_fn=gen_fn)
        for k in variants:
            ed.apply(e, k)
            rg = ed.last_regen
            log("%s v%d: tool/gen.sh %s %.1f s, exit %s, changed %s" % (
                e.id, k, " ".join(e.regen), rg["s"], rg["exit"], ", ".join(rg["changed"]) or "nothing"))
            if not rg["changed"]:
                problems.append("%s v%d: the regeneration changed no generated file" % (e.id, k))
            c = check_fn(root, list(e.regen))
            log("%s v%d: tool/gen.sh --check after apply: exit %s (%.1f s)" % (e.id, k, c["exit"], c["s"]))
            if c["exit"] != 0:
                problems.append("%s v%d: generated code stale after apply: %s" % (e.id, k, c["tail"][-300:]))
        ed.revert(e)
        dirty = git_status(root)
        c = check_fn(root, list(e.regen))
        log("%s revert: git status %s; tool/gen.sh --check exit %s" % (
            e.id, "clean" if not dirty else dirty[:5], c["exit"]))
        if dirty:
            problems.append("%s: tree not byte-identical after the revert: %s" % (e.id, dirty[:5]))
        if c["exit"] != 0:
            problems.append("%s: generated code stale after the revert" % e.id)
    return problems


# --- expected sets -------------------------------------------------------------------------------
def _label(rel, root):
    """The source-file label of `rel` in the tree at `root` (its package: the nearest BUILD)."""
    d = os.path.dirname(rel)
    while d and not any(os.path.exists(os.path.join(root, d, b)) for b in ("BUILD.bazel", "BUILD")):
        d = os.path.dirname(d)
    return "//%s:%s" % (d, os.path.relpath(rel, d))


def _swap(obj, old, new):
    if isinstance(obj, str):
        return obj.replace(old, new)
    if isinstance(obj, (list, tuple)):
        return type(obj)(_swap(x, old, new) for x in obj)
    if isinstance(obj, dict):
        return {k: _swap(v, old, new) for k, v in obj.items()}
    return obj


def expected_terms(edit, build, root=REPO):
    """The edit's terms for `build`, with the edited file's label as the tree at `root` has it
    (T-0094 OPT 3: in a tree from before a move the file, and its label, are at the old path)."""
    cfg = CONFIG_OF[build]
    terms = edit.expected.get(cfg)
    rel = edit.path_in(root)
    if rel == edit.path or terms is None:
        return terms
    return _swap(terms, _label(edit.path, root), _label(rel, root))


def resolve_terms(terms, query_fn, pairs, hi=False):
    """terms -> set of (mnemonic, label) present in `pairs` (the build kind's action graph).
    `query_fn(expr)` returns the labels of a bazel query expression (memoised by the caller).
    With `hi`, a group also takes its HI_ONLY mnemonics (T-0098)."""
    out = set()
    for group, expr in terms:
        labels = set(query_fn(expr))
        mnems = set(GROUPS[group]) | (set(HI_ONLY.get(group, ())) if hi else set())
        out |= {(m, l) for (m, l) in pairs if m in mnems and l in labels}
    return out


def main(argv):
    cmd = argv[1] if len(argv) > 1 else "list"
    if cmd == "list":
        for e in EDITS.values():
            print("%-4s  %-15s %-11s %s%s" % (e.id, e.desc, ",".join(e.builds), e.path,
                                              "  (regenerates %s)" % ", ".join(e.regen) if e.regen
                                              else ""))
        return 0
    if cmd == "verify-reversible":
        p = verify_reversible()
        print("\n".join(p) if p else "OK: every edit reverts byte for byte")
        return 1 if p else 0
    if cmd == "verify-regen":
        if len(argv) < 3:
            print("usage: edits.py verify-regen <private clone>", file=sys.stderr)
            return 2
        p = verify_regen(os.path.abspath(argv[2]))
        print("\n".join(p) if p else "OK: every regenerating edit applies, regenerates and reverts "
                                     "byte for byte, and the generated code is current throughout")
        return 1 if p else 0
    state = os.path.join(REPO, "tool", "perf", "perf-out", STATE_NAME)
    os.makedirs(os.path.dirname(state), exist_ok=True)
    ed = Editor(REPO, state)
    if cmd == "apply":
        print(ed.apply(EDITS[argv[2]], int(argv[3])))
        if ed.last_regen:
            print(json.dumps(ed.last_regen))
        return 0
    if cmd == "revert":
        print(ed.revert(EDITS[argv[2]]))
        return 0
    if cmd == "revert-all":
        print("\n".join(ed.revert_all()) or "nothing to revert")
        return 0
    print(__doc__)
    return 2


if __name__ == "__main__":
    sys.exit(main(sys.argv))
