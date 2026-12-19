"""T-0091-AC3 (ADR-0019): no code generator in the Bazel build.

Three probes, each a subcommand that prints one line per violation (naming the file or target and
citing ADR-0019) and exits 1 on any, else 0:

  l10n <repo root>    any `l10n.yaml` file in the tree (tracked or not): rules_flutter >= 0.31 runs
                      gen-l10n inside Bazel for every workspace member that has one, with no opt-out,
                      and drops the committed copies from `srcs`. Options live in `l10n.gen.yaml`.
  kinds               stdin: `bazel query --output=label_kind` over GENERATOR_KINDS; any target fails.
  mnemonics           stdin: `bazel aquery --output=summary`; any GENERATOR_MNEMONICS action fails.

The kinds and mnemonics are read from the pinned rules' source (rules_dart-v0.38.0 /
rules_flutter-v0.42.0 in T-0091; re-derived at rules_dart-v0.44.0 / rules_flutter-v0.49.0 in T-0093,
unchanged; at rules_dart-v1.1.0 / rules_flutter-v1.1.0 in T-0098: one new runner rule,
`build_runner_unavailable_binary`, the mnemonics unchanged): every rule whose action writes Dart source for
the build. Re-derive at every pin move.
"""
import os
import re
import sys

# rules_flutter flutter/private/flutter_gen_l10n.bzl: `flutter_gen_l10n` (mnemonic FlutterGenL10n),
# declared implicitly as `<pkg>:_gen_l10n` by flutter_library/flutter_test/flutter_application in a
# package with an l10n.yaml (`l10n_attach`). rules_dart dart/build_runner/private/build_runner.bzl:
# `dart_build_runner_rule` (the `dart_build_runner` macro; mnemonic DartBuildRunner) and the rules of
# its runner: `build_runner_entry`, `build_runner_tool`, `build_runner_facts`, `build_runner_sdk_summary`,
# `build_runner_unavailable`, `build_runner_unavailable_binary` (rules_dart >= 1.0).
GENERATOR_KINDS = (
    'flutter_gen_l10n',
    'dart_build_runner_rule',
    'build_runner_entry',
    'build_runner_tool',
    'build_runner_facts',
    'build_runner_sdk_summary',
    'build_runner_unavailable',
    'build_runner_unavailable_binary',
)
GENERATOR_MNEMONICS = (
    'FlutterGenL10n',
    'DartBuildRunner',
    'DartBuildRunnerEntry',
    'DartBuildRunnerFacts',
    'DartBuildRunnerSdkSummary',
)
# Files named l10n.yaml that may exist on purpose (a test fixture meant to hold one). None today.
L10N_EXCEPTIONS = ()
_SKIP_DIRS = {'.git', '.dart_tool', 'build', 'node_modules'}


def l10n_files(root):
    """Paths (relative to root) of every l10n.yaml outside build outputs and the exceptions."""
    found = []
    for d, dirs, files in os.walk(root):
        dirs[:] = [x for x in dirs if x not in _SKIP_DIRS and not x.startswith('bazel-')]
        if 'l10n.yaml' in files:
            rel = os.path.relpath(os.path.join(d, 'l10n.yaml'), root)
            if rel not in L10N_EXCEPTIONS:
                found.append(rel)
    return sorted(found)


def generator_targets(label_kind_text):
    """(kind, label) of every `<kind> rule <label>` line whose kind is a generator kind."""
    out = []
    for line in label_kind_text.splitlines():
        m = re.match(r'^(\S+) rule (\S+)$', line.strip())
        if m and m.group(1) in GENERATOR_KINDS:
            out.append((m.group(1), m.group(2)))
    return out


def generator_mnemonics(summary_text):
    """(mnemonic, count) of every generator mnemonic in an `aquery --output=summary`."""
    out = []
    for line in summary_text.splitlines():
        m = re.match(r'^\s+([A-Za-z0-9]+): (\d+)$', line)
        if m and m.group(1) in GENERATOR_MNEMONICS and int(m.group(2)) > 0:
            out.append((m.group(1), int(m.group(2))))
    return out


def main(argv):
    cmd = argv[1] if len(argv) > 1 else ''
    if cmd == 'l10n':
        bad = l10n_files(argv[2])
        for f in bad:
            print('L10N_YAML %s  (rules_flutter would run gen-l10n in Bazel and drop the committed '
                  'output, ADR-0019; put the options in l10n.gen.yaml)' % f)
        print('l10n.yaml files: %d' % len(bad))
    elif cmd == 'kinds':
        bad = generator_targets(sys.stdin.read())
        for kind, label in bad:
            print('GENERATOR_TARGET %s  (%s: a code generator in the build, ADR-0019)' % (label, kind))
        print('generator targets: %d (kinds checked: %s)' % (len(bad), ', '.join(GENERATOR_KINDS)))
    elif cmd == 'mnemonics':
        bad = generator_mnemonics(sys.stdin.read())
        for mn, n in bad:
            print('GENERATOR_ACTION %s: %d  (a code generator action in the app\'s graph, ADR-0019)' % (mn, n))
        print('generator actions: %d (mnemonics checked: %s)' % (sum(n for _, n in bad), ', '.join(GENERATOR_MNEMONICS)))
    else:
        print('usage: no_generator_in_build.py l10n <root> | kinds | mnemonics', file=sys.stderr)
        return 2
    return 1 if bad else 0


if __name__ == '__main__':
    sys.exit(main(sys.argv))
