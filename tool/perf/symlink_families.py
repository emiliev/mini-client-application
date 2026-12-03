"""Symlink action families from `bazel aquery` text output (T-0084, F-0082 H3).

Reads `aquery --output=text` on stdin (or a file) and groups the `Symlink`
actions by the staging family their output belongs to, so a before/after
count can name which family moved. Python 3.9 stdlib; run as `python3 -I`.

    tool/bazelw aquery --config=lint 'mnemonic("Symlink", set(//...))' \
        | python3 -I tool/perf/symlink_families.py --label B4 > b4.json

A family is the staging directory the link is declared under:

| Family | Output path shape (below `bin/`) | Declared by (ai_rules_dart / ai_rules_flutter) |
|---|---|---|
| `analyze.extpkgs` | `<t>.dart_analyze[.<v>].extpkgs/<pkg>/...` | `project_staging.bzl` `_stage_external_links` |
| `analyze.shared_pkg` | `<lib>.dart_analyze_pkg/<pkg>/...` (after T-0084) | `project_staging.bzl` shared staging |
| `analyze.proj.src` | `<t>.dart_analyze[.<v>].proj/src/...` | `project_staging.bzl` `_stage_src_links` |
| `codegen.pkg_roots` | `<t>.pkg_roots[.<h>]/...` | `common.bzl` `synth_package_config` |
| `summary_root` | `<t>.summary_root/...` | `dart_analyzer_summary.bzl` |
| `kmod.stage` | `<t>....kmod.<h>.stage/...` | kernel module staging |
| `other` | anything else | |
"""

import argparse
import collections
import json
import re
import sys

_FAMILIES = (
    ("analyze.extpkgs", re.compile(r"\.dart_analyze(\.[^/]+)?\.extpkgs/")),
    ("analyze.shared_pkg", re.compile(r"\.dart_analyze_pkg/")),
    ("analyze.proj.src", re.compile(r"\.dart_analyze(\.[^/]+)?\.proj/")),
    ("codegen.pkg_roots", re.compile(r"\.pkg_roots[^/]*/")),
    ("summary_root", re.compile(r"\.summary_root[^/]*/")),
    ("kmod.stage", re.compile(r"\.kmod\.[0-9a-f]+\.stage/")),
)


def classify(output_path):
    """Returns the family name of one Symlink output path."""
    for name, pattern in _FAMILIES:
        if pattern.search(output_path):
            return name
    return "other"


def iter_actions(lines):
    """Yields (mnemonic, target, outputs) per action of aquery text output."""
    mnemonic = target = None
    outputs = ""
    started = False
    for line in lines:
        if line.startswith("action "):
            if started:
                yield mnemonic, target, outputs
            started = True
            mnemonic = target = None
            outputs = ""
            continue
        stripped = line.strip()
        if stripped.startswith("Mnemonic: "):
            mnemonic = stripped[len("Mnemonic: "):]
        elif stripped.startswith("Target: "):
            target = stripped[len("Target: "):]
        elif stripped.startswith("Outputs: ["):
            outputs = stripped[len("Outputs: ["):].rstrip("]")
    if started:
        yield mnemonic, target, outputs


def summarise(lines, top=10):
    """Counts actions per mnemonic and Symlinks per family and owning target."""
    by_mnemonic = collections.Counter()
    by_family = collections.Counter()
    targets_by_family = collections.defaultdict(collections.Counter)
    for mnemonic, target, outputs in iter_actions(lines):
        by_mnemonic[mnemonic] += 1
        if mnemonic != "Symlink":
            continue
        family = classify(outputs)
        by_family[family] += 1
        targets_by_family[family][target] += 1
    return {
        "actions": sum(by_mnemonic.values()),
        "by_mnemonic": dict(by_mnemonic.most_common()),
        "symlink_by_family": dict(by_family.most_common()),
        "targets_per_family": {f: len(c) for f, c in targets_by_family.items()},
        "top_targets_per_family": {
            f: c.most_common(top) for f, c in targets_by_family.items()
        },
    }


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("input", nargs="?", help="aquery text output (default: stdin)")
    parser.add_argument("--label", default="", help="build kind recorded in the JSON")
    parser.add_argument("--top", type=int, default=10)
    args = parser.parse_args(argv)
    if args.input:
        with open(args.input, encoding="utf-8") as fh:
            result = summarise(fh, args.top)
    else:
        result = summarise(sys.stdin, args.top)
    result["label"] = args.label
    json.dump(result, sys.stdout, indent=1, sort_keys=True)
    sys.stdout.write("\n")
    return 0


if __name__ == "__main__":
    sys.exit(main())
