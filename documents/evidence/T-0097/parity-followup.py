"""T-0097 parity follow-up: seeds the main run could not settle (an error seed in the same package
cut the analysis of its tests; two expectations were wrong). One package per seed kind, no errors."""
import json
import os
import sys

W = "/Users/emililiev/projects/flutter/mini-client/.claude/worktrees/agent-af3535810d7e73c0b"
sys.path.insert(0, os.path.join(W, "tool", "perf"))
import analyzer_parity as ap  # noqa: E402

L = "/tmp/mc-T-0097-step1/followup"
os.makedirs(L, exist_ok=True)
CL = "feature/characters/characters_list"
SEEDS = [
    ap.Seed("F01", "unused import (dart:collection)", "library", "utility/mc_formatters/lib/src/money.dart",
            "top", "import 'dart:collection'; // mc-seed F01\n", ["unused_import"]),
    ap.Seed("F02", "unused import (package:)", "library", "utility/mc_formatters/lib/src/money.dart", "top",
            "import 'package:intl/intl.dart'; // mc-seed F02\n", ["unused_import"]),
    ap.Seed("F03", "deprecated member of the same package", "library", "utility/mc_formatters/lib/src/money.dart",
            "append", "\n// mc-seed F03\n@Deprecated('mc-seed')\nvoid mcSeedOldLocal() {}\n\n"
            "void mcSeedUseOldLocal() => mcSeedOldLocal();\n", ["deprecated_member_use_from_same_package"]),
    ap.Seed("F04", "lint in a committed `*.g.dart` (excluded by the options)", "generated",
            CL + "/lib/src/domain/model/character_dto.g.dart", "append",
            "\n// mc-seed F04\nmcSeedGenerated() => 1;\n", []),
    ap.Seed("F05", "lint in a committed generated BDD test (excluded by the options)", "generated",
            CL + "/test/feature/characters_list_paging_test.dart", "append",
            "\n// mc-seed F05\nmcSeedGeneratedTest() => 1;\n", []),
]


def main():
    clone = ap.Clone(sys.argv[1] if len(sys.argv) > 1 else "HEAD")
    rep = {"commit": clone.commit}
    try:
        ap._run(["fvm", "flutter", "pub", "get", "--offline"], clone.root, os.path.join(L, "pub.log"))
        locs = ap.place(clone.root, SEEDS)
        rc, s = ap.stock_flutter(clone, ["utility/mc_formatters", CL], os.path.join(L, "stock.log"))
        brc, out = clone.lint(["//utility/mc_formatters/...", "//%s/..." % CL], os.path.join(L, "bazel.log"))
        b = ap.parse_bazel(out)
        rep["rows"] = ap.seed_rows(SEEDS, locs, ap.dedup(s), b)
        rep["stock_exit"], rep["bazel_exit"] = rc, brc
    finally:
        clone.close()
    with open(os.path.join(L, "followup.json"), "w") as f:
        json.dump(rep, f, indent=1)
    for r in rep["rows"]:
        print("| %(id)s | %(what)s | `%(location)s` | %(stock)s | %(bazel)s | %(verdict)s |" % r)


main()
