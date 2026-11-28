"""Edit set, lite (T-0082; stands in for P2-10's `tool/edits` corpus until it exists).

Every edit is a reversible, scripted change to a real file. `apply(edit, k)` writes variant `k` computed
from the recorded pre-image (never from the current bytes), so variants never accumulate and each
repeat of a cell gets content no earlier repeat had (KD-8: no action-cache hits across repeats).
`revert(edit)` writes the pre-image back and checks its SHA-256.

The expected rebuilt sets follow plan 02 §6.3. They are written down here, before anything is measured,
as terms `(group, query)`: a mnemonic group and a `bazel query` expression for the labels. `resolve`
expands them into (mnemonic, label) pairs, intersected with the pairs that exist in the build kind's
action graph (`aquery`), so a term never asks for an action that cannot exist.

Run as `python3 -I tool/perf/edits.py list | apply ID K | revert ID | verify-reversible`.
"""
import hashlib
import json
import os
import struct
import sys
import zlib

REPO = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
STATE_NAME = ".mc-perf-edits.json"  # pre-images live in the runner's out dir, never in the tree

# --- mnemonic groups (plan 02 §6.2, mapped to the mnemonics the pinned rules emit) ---------------
GROUPS = {
    "K": ["DartKernel", "DartAnalyzerSummary", "DartImportCheck"],
    "Az": ["DartAnalyze", "DartFix", "DartFormat"],
    "Cg": ["DartCodegen", "DartSqlCodegen"],  # the BDD generator runs under DartSqlCodegen (patch 0003)
    "Ag": ["DartAggregateCodegen"],
    "L": ["DartKernelLink", "FlutterExtractLibraryTags"],
    "TR": ["TestRunner"],
    "L10n": ["FlutterGenL10n"],
    "AB": ["FlutterAssetBundle"],
    "SIMLINK": ["DartKernelLink", "FlutterIOSDebugAssets", "BundleApp", "ProcessAndSign"],
    "SIMPKG": ["GenerateCodesigningDossier", "CreateCombinedDossierZip"],
    "CA": ["FlutterIOSDebugAssets", "FlutterIOSCopyAssets"],
    "PKG": ["BundleApp", "ProcessAndSign"],
    "DEV": ["FlutterKernelCompile", "FlutterAotMacho", "FlutterIOSRetagDylib"],
    "DEVPKG": ["FlutterConstFinder", "FlutterIOSCopyAssets"],
}

# Build kind -> plan 02 config. B4 (lint) builds //... with the analyze groups: `test` minus TR.
CONFIG_OF = {"B1": "sim", "B2": "device", "B3": "test", "B4": "lint"}

APP = "//app/mini_client:mini_client_app"
APP_IOS = "//app/mini_client:mini_client_ios"
APP_FW = "//app/mini_client:__mini_client_ios_app_framework"
APP_LABELS = "set(%s %s %s)" % (APP, APP_IOS, APP_FW)

F_PKG = "//feature/trivia/trivia_quiz"  # largest_leaf_feature: most lib LOC, only the app depends on it
F = F_PKG + ":trivia_quiz"
U = "//utility/mc_prelude:mc_prelude"  # hottest_utility stand-in (P2 names mc_prelude for E03/E04)


def owners(src):
    """Non-test rules that list `src` directly (libraries, staging libraries, codegen)."""
    return "rdeps(//..., %s, 1) except tests(//...) except %s" % (src, src)


def tests_of(x):
    """t(X): every test whose closure contains X (P2's 'tests in packages X' read transitively)."""
    return "tests(rdeps(//..., %s))" % x


def d1(x):
    """D1(X): direct dependents of X, tests included."""
    return "rdeps(//..., %s, 1) except %s" % (x, x)


def r(x):
    return "rdeps(//..., %s)" % x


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
    def __init__(self, eid, desc, path, transforms, builds, expected, probe=""):
        self.id = eid
        self.desc = desc
        self.path = path  # repo-relative
        self.transforms = transforms
        self.builds = builds
        self.expected = expected  # config -> {"lo": [(group, query)], "hi": [...]}
        self.probe = probe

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


def _corpus():
    E = {}
    # E01: leaf body. A statement in a method body of F's play bloc (P2: a log string in F's bloc; this
    # bloc logs nothing, so an always-true assert stands in). The bloc is also a freezed and an
    # injectable source, so its two codegen lanes are expected too.
    src = F_PKG + ":lib/src/presentation/bloc/trivia_play_bloc.dart"
    lo = [("K", owners(src)), ("Az", owners(src)), ("Cg", owners(src)),
          ("L", tests_of(src)), ("TR", tests_of(src))]
    test = {"lo": lo, "hi": lo + [("Ag", F_PKG + ":di_config")]}
    E["E01"] = Edit(
        "E01", "leaf body", "feature/trivia/trivia_quiz/lib/src/presentation/bloc/trivia_play_bloc.dart",
        [Replace("    _due?.cancel();\n    return super.close();\n",
                 "    _due?.cancel();\n    assert('mc-perf E01 v{k}'.isNotEmpty);\n"
                 "    return super.close();\n")],
        ["B1", "B2", "B3", "B4"],
        {"test": test, "lint": _lint(test),
         "sim": {"lo": [("K", owners(src)), ("Cg", owners(src)), ("SIMLINK", APP_LABELS)],
                 "hi": [("K", owners(src)), ("Cg", owners(src)), ("Ag", F_PKG + ":di_config"),
                        ("SIMLINK", APP_LABELS), ("SIMPKG", APP_LABELS)]},
         "device": {"lo": [("K", owners(src)), ("Cg", owners(src)), ("DEV", APP_LABELS)],
                    "hi": [("K", owners(src)), ("Cg", owners(src)), ("Ag", F_PKG + ":di_config"),
                           ("DEV", APP_LABELS), ("DEVPKG", APP_LABELS)]}},
        probe="H-CUTOFF")

    # E02: leaf API. An optional named parameter with a default on F's exported flow constructor.
    src = F_PKG + ":lib/src/flow/trivia_quiz_flow.dart"
    lo = [("K", owners(src)), ("Az", owners(src)), ("K", d1(F)), ("Az", d1(F)), ("Cg", d1(F)),
          ("L", tests_of(F)), ("TR", tests_of(F))]
    hi = [("K", r(F)), ("Az", r(F)), ("Cg", r(F)), ("Ag", r(F)), ("L", tests_of(F)), ("TR", tests_of(F))]
    test = {"lo": lo, "hi": hi}
    E["E02"] = Edit(
        "E02", "leaf API", "feature/trivia/trivia_quiz/lib/src/flow/trivia_quiz_flow.dart",
        [Insert("    this.seed,\n", "    this.mcPerfV{k} = 0,\n"),
         Insert("  final TriviaQuizNavigator navigator;\n",
                "\n  /// mc-perf E02 variant {k}.\n  final int mcPerfV{k};\n")],
        ["B1", "B3", "B4"],
        {"test": test, "lint": _lint(test),
         "sim": {"lo": [("K", owners(src)), ("K", d1(F)), ("Cg", d1(F)), ("SIMLINK", APP_LABELS)],
                 "hi": [("K", r(F)), ("Cg", r(F)), ("Ag", r(F)), ("SIMLINK", APP_LABELS),
                        ("SIMPKG", APP_LABELS)]}},
        probe="outline change, one hop")

    # E03: core-utility body. A statement in mc_prelude's Result.fromAsync.
    src = "//utility/mc_prelude:lib/src/result.dart"
    lo = [("K", owners(src)), ("Az", owners(src)), ("L", tests_of(U)), ("TR", tests_of(U))]
    test = {"lo": lo, "hi": lo}
    E["E03"] = Edit(
        "E03", "core body", "utility/mc_prelude/lib/src/result.dart",
        [Insert("    Future<T> Function() func,\n  ) async {\n",
                "    assert('mc-perf E03 v{k}'.isNotEmpty);\n")],
        ["B1", "B2", "B3", "B4"],
        {"test": test, "lint": _lint(test),
         "sim": {"lo": [("K", owners(src)), ("SIMLINK", APP_LABELS)],
                 "hi": [("K", owners(src)), ("SIMLINK", APP_LABELS), ("SIMPKG", APP_LABELS)]},
         "device": {"lo": [("K", owners(src)), ("DEV", APP_LABELS)],
                    "hi": [("K", owners(src)), ("DEV", APP_LABELS), ("DEVPKG", APP_LABELS)]}},
        probe="H-CUTOFF, H-TESTLINK")

    # E04: core-utility API. A new public method on Result (P2: `Result.tap`).
    lo = [("K", owners(src)), ("Az", owners(src)), ("K", d1(U)), ("Az", d1(U)),
          ("L", tests_of(U)), ("TR", tests_of(U))]
    hi = [("K", r(U)), ("Az", r(U)), ("Cg", r(U)), ("Ag", r(U)), ("L", tests_of(U)), ("TR", tests_of(U))]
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
         "sim": {"lo": [("K", owners(src)), ("K", d1(U)), ("SIMLINK", APP_LABELS)],
                 "hi": [("K", r(U)), ("Cg", r(U)), ("Ag", r(U)), ("SIMLINK", APP_LABELS),
                        ("SIMPKG", APP_LABELS)]},
         "device": {"lo": [("K", owners(src)), ("K", d1(U)), ("DEV", APP_LABELS)],
                    "hi": [("K", r(U)), ("Cg", r(U)), ("Ag", r(U)), ("DEV", APP_LABELS),
                           ("DEVPKG", APP_LABELS)]}},
        probe="API fan-out, unused_inputs_list")

    # E07: freezed field. A nullable field with @JsonKey on F's QuestionDto (includeIfNull: false, so the
    # contract round-trip stays byte-identical).
    src = F_PKG + ":lib/src/domain/model/trivia_dto.dart"
    trio = "set(%s:_trivia_dto_freezed %s:_trivia_dto_json_part %s:_trivia_dto_g)" % (F_PKG, F_PKG, F_PKG)
    lo = [("Cg", trio), ("K", owners(src)), ("Az", owners(src)), ("K", d1(F)), ("Az", d1(F)),
          ("L", tests_of(F)), ("TR", tests_of(F))]
    hi = lo + [("Cg", r(src)), ("Ag", r(src)), ("K", r(F)), ("Az", r(F)), ("Cg", r(F))]
    test = {"lo": lo, "hi": hi}
    E["E07"] = Edit(
        "E07", "freezed field", "feature/trivia/trivia_quiz/lib/src/domain/model/trivia_dto.dart",
        [Replace("    int? comicId,\n  }) = _QuestionDto;\n",
                 "    int? comicId,\n    @JsonKey(name: 'mcPerfV{k}') String? mcPerfV{k},\n"
                 "  }) = _QuestionDto;\n")],
        ["B1", "B2", "B3", "B4"],
        {"test": test, "lint": _lint(test),
         "sim": {"lo": [("Cg", trio), ("K", owners(src)), ("K", d1(F)), ("SIMLINK", APP_LABELS)],
                 "hi": [("Cg", r(src)), ("Ag", r(src)), ("K", r(F)), ("K", owners(src)), ("Cg", r(F)),
                        ("SIMLINK", APP_LABELS), ("SIMPKG", APP_LABELS)]},
         "device": {"lo": [("Cg", trio), ("K", owners(src)), ("DEV", APP_LABELS)],
                    "hi": [("Cg", r(src)), ("Ag", r(src)), ("K", r(F)), ("K", owners(src)),
                           ("DEV", APP_LABELS), ("DEVPKG", APP_LABELS)]}},
        probe="H-CODEGEN-COST, codegen cutoff")

    # E09: l10n string. The `en` value of an existing key that no test asserts.
    src = F_PKG + ":lib/src/l10n/trivia_quiz_en.arb"
    lo = [("L10n", F_PKG + ":_l10n"), ("K", F), ("Az", F), ("L", tests_of(F)), ("TR", tests_of(F))]
    test = {"lo": lo, "hi": lo}
    E["E09"] = Edit(
        "E09", "l10n string", "feature/trivia/trivia_quiz/lib/src/l10n/trivia_quiz_en.arb",
        [Replace('"triviaQuitMessage": "Your answers so far will be lost.",',
                 '"triviaQuitMessage": "Your answers so far will be lost (v{k}).",')],
        ["B1", "B2", "B3"],
        {"test": test,
         "sim": {"lo": [("L10n", F_PKG + ":_l10n"), ("K", F), ("SIMLINK", APP_LABELS)],
                 "hi": [("L10n", F_PKG + ":_l10n"), ("K", F), ("SIMLINK", APP_LABELS),
                        ("SIMPKG", APP_LABELS)]},
         "device": {"lo": [("L10n", F_PKG + ":_l10n"), ("K", F), ("DEV", APP_LABELS)],
                    "hi": [("L10n", F_PKG + ":_l10n"), ("K", F), ("DEV", APP_LABELS),
                           ("DEVPKG", APP_LABELS)]}},
        probe="cutoff through codegen")

    # E11: asset. A byte change in a placeholder PNG of mc_fixtures_media (features carry no assets).
    src = "//utility/mc_fixtures_media:assets/characters/023.png"
    test = {"lo": [("AB", tests_of(src)), ("TR", tests_of(src))],
            "hi": [("AB", r(src)), ("TR", tests_of(src))]}
    E["E11"] = Edit(
        "E11", "asset", "utility/mc_fixtures_media/assets/characters/023.png", [PngText()],
        ["B1", "B2", "B3"],
        {"test": test,
         "sim": {"lo": [("AB", APP), ("CA", APP_FW), ("PKG", APP_IOS)],
                 "hi": [("AB", r(src)), ("CA", APP_FW), ("PKG", APP_IOS), ("SIMPKG", APP_IOS)]},
         "device": {"lo": [("AB", APP), ("CA", APP_FW)],
                    "hi": [("AB", r(src)), ("CA", APP_FW)]}},
        probe="asset precision")

    # E13: BDD scenario. A new scenario in F's timer feature that reuses existing steps.
    gen = F_PKG + ":_bdd_test_gen_test_feature_trivia_quiz_timer"
    bdd = F_PKG + ":bdd_test"
    lo = [("Cg", gen), ("K", bdd), ("L", bdd), ("TR", bdd)]
    test = {"lo": lo, "hi": lo + [("Az", bdd)]}
    E["E13"] = Edit(
        "E13", "BDD scenario", "feature/trivia/trivia_quiz/test/feature/trivia_quiz_timer.feature",
        [Append("\n  @T-0064-AC4\n"
                "  Scenario: Without reduce motion the countdown is a ring (mc-perf v{k})\n"
                "    When I open the round {'all'} {'easy'} of seed {42}\n"
                "    Then the countdown is a ring around the number\n")],
        ["B3", "B4"],
        {"test": test, "lint": _lint(test)},
        probe="BDD shim granularity")
    return E


EDITS = _corpus()
# E16 is a control, not a file edit: apply E01, build, revert, build with a private disk cache; the
# second build must execute 0 actions (all cache hits). See run_matrix.py.
CONTROL_E16 = {"edit": "E01", "builds": ["B1", "B3"]}


# --- apply / revert ------------------------------------------------------------------------------
def sha(data):
    return hashlib.sha256(data).hexdigest()


class Editor:
    """Applies variants and reverts. The pre-image of every touched file is kept in memory and, if a
    `state_path` is given, on disk, so a crashed run can still be reverted (`revert-all`)."""

    def __init__(self, root=REPO, state_path=None):
        self.root = root
        self.state_path = state_path
        self.pre = {}  # rel path -> bytes
        self.applied = {}  # rel path -> (edit id, variant)
        if state_path and os.path.exists(state_path):
            with open(state_path) as f:
                st = json.load(f)
            for rel, rec in st.get("pre", {}).items():
                self.pre[rel] = bytes.fromhex(rec)

    def _save(self):
        if not self.state_path:
            return
        tmp = self.state_path + ".tmp"
        with open(tmp, "w") as f:
            json.dump({"pre": {k: v.hex() for k, v in self.pre.items()},
                       "applied": self.applied}, f)
        os.replace(tmp, self.state_path)

    def _abs(self, rel):
        return os.path.join(self.root, rel)

    def apply(self, edit, k):
        rel = edit.path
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
        return sha(data)

    def revert(self, edit_or_path):
        rel = edit_or_path.path if isinstance(edit_or_path, Edit) else edit_or_path
        if rel not in self.pre:
            return None
        pre = self.pre[rel]
        with open(self._abs(rel), "wb") as f:
            f.write(pre)
        with open(self._abs(rel), "rb") as f:
            if sha(f.read()) != sha(pre):
                raise RuntimeError("revert of %s is not byte-identical" % rel)
        self.applied.pop(rel, None)
        del self.pre[rel]
        self._save()
        return sha(pre)

    def revert_all(self):
        done = []
        for rel in list(self.pre):
            self.revert(rel)
            done.append(rel)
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


def all_paths():
    return sorted({e.path for e in EDITS.values()})


def verify_reversible(root=REPO, variants=(1, 2, 3)):
    """Apply every variant of every edit and revert; True if every file comes back byte-identical and
    every variant differs from the others."""
    before = tree_hash(root, all_paths())
    ed = Editor(root)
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
    after = tree_hash(root, all_paths())
    if before != after:
        problems.append("tree hash changed: %s -> %s" % (before, after))
    return problems


# --- expected sets -------------------------------------------------------------------------------
def expected_terms(edit, build):
    cfg = CONFIG_OF[build]
    return edit.expected.get(cfg)


def resolve_terms(terms, query_fn, pairs):
    """terms -> set of (mnemonic, label) present in `pairs` (the build kind's action graph).
    `query_fn(expr)` returns the labels of a bazel query expression (memoised by the caller)."""
    out = set()
    for group, expr in terms:
        labels = set(query_fn(expr))
        mnems = set(GROUPS[group])
        out |= {(m, l) for (m, l) in pairs if m in mnems and l in labels}
    return out


def main(argv):
    cmd = argv[1] if len(argv) > 1 else "list"
    if cmd == "list":
        for e in EDITS.values():
            print("%s  %-14s %-5s %s" % (e.id, e.desc, ",".join(e.builds), e.path))
        return 0
    if cmd == "verify-reversible":
        p = verify_reversible()
        print("\n".join(p) if p else "OK: every edit reverts byte for byte")
        return 1 if p else 0
    state = os.path.join(REPO, "tool", "perf", "perf-out", STATE_NAME)
    os.makedirs(os.path.dirname(state), exist_ok=True)
    ed = Editor(REPO, state)
    if cmd == "apply":
        print(ed.apply(EDITS[argv[2]], int(argv[3])))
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
