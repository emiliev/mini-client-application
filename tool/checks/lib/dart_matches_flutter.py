"""Verdict for tool/checks/T-0093-AC3_dart_matches_flutter.sh (T-0093, F-0093).

Every build action runs on the Dart inside the Flutter SDK (the Verifier of T-0093 checked the action
graph); rules_dart's own Dart SDK is the host SDK of its repository-phase tools (the pub archive scanner)
and of their source builds. MODULE.bazel pins it by hand (`dart.toolchain(dart_version = ...)`, F-0093),
so a later Flutter bump must move it too, or the build holds two Dart versions. This compares three values:

  - the `dart_version` pin in MODULE.bazel (optional: without it rules_dart's default is used);
  - the version of the Dart SDK repository rules_dart resolves for the host (its `version` file);
  - the Flutter SDK's bundled Dart (`<flutter repo>/dart-sdk/version`).

usage: python3 -I dart_matches_flutter.py <MODULE.bazel> <dart sdk version file> <flutter dart-sdk/version file>
Prints one line per value, a `MISMATCH ...` line per difference, and a last summary line. Exit 0 or 1.
"""
import re
import sys

_DART_PIN = re.compile(r'^\s*dart\.toolchain\((?P<args>[^)]*)\)', re.M)
_FLUTTER_PIN = re.compile(r'^\s*flutter\.toolchain\((?P<args>[^)]*)\)', re.M)


def _strip_comments(text):
    return "\n".join(l.split("#", 1)[0] for l in text.splitlines())


def _arg(call_args, name):
    m = re.search(r'\b%s\s*=\s*"([^"]+)"' % re.escape(name), call_args)
    return m.group(1) if m else None


def pins(module_text):
    """(dart_version pin or None, flutter_version pin or None) from MODULE.bazel's text."""
    text = _strip_comments(module_text)
    dart = [_arg(m.group("args"), "dart_version") for m in _DART_PIN.finditer(text)]
    flutter = [_arg(m.group("args"), "flutter_version") for m in _FLUTTER_PIN.finditer(text)]
    dart = [d for d in dart if d]
    flutter = [f for f in flutter if f]
    return (dart[0] if dart else None), (flutter[0] if flutter else None), len(dart), len(flutter)


def read_version(path):
    """The first token of a version file ("3.13.5" from "3.13.5\\n"); None when missing or empty."""
    try:
        with open(path) as fh:
            tok = fh.read().split()
    except OSError:
        return None
    return tok[0] if tok else None


def verdict(module_text, dart_sdk_version, flutter_dart_version):
    """(lines, ok) for the three values."""
    dart_pin, flutter_pin, n_dart, n_flutter = pins(module_text)
    lines = [
        "MODULE.bazel flutter_version: %s" % (flutter_pin or "(none)"),
        "MODULE.bazel dart_version: %s" % (dart_pin or "(none: rules_dart's default)"),
        "rules_dart's Dart SDK for the host: %s" % (dart_sdk_version or "(not found)"),
        "the Flutter SDK's bundled Dart (dart-sdk/version): %s" % (flutter_dart_version or "(not found)"),
    ]
    bad = []
    if n_dart > 1:
        bad.append("MISMATCH MODULE.bazel has %d dart.toolchain(dart_version = ...) calls; keep one" % n_dart)
    if not flutter_dart_version:
        bad.append("MISMATCH the Flutter SDK's dart-sdk/version was not found")
    if not dart_sdk_version:
        bad.append("MISMATCH rules_dart's Dart SDK version was not found")
    if flutter_dart_version and dart_sdk_version and dart_sdk_version != flutter_dart_version:
        bad.append("MISMATCH rules_dart's Dart SDK %s != Flutter %s's Dart %s: rules_dart's tools (the pub scanner) would run on "
                   "another Dart than the build; set dart.toolchain(dart_version = \"%s\") in MODULE.bazel"
                   % (dart_sdk_version, flutter_pin or "?", flutter_dart_version, flutter_dart_version))
    if dart_pin and flutter_dart_version and dart_pin != flutter_dart_version:
        bad.append("MISMATCH MODULE.bazel dart_version %s != Flutter %s's Dart %s"
                   % (dart_pin, flutter_pin or "?", flutter_dart_version))
    if dart_pin and dart_sdk_version and dart_pin != dart_sdk_version:
        bad.append("MISMATCH MODULE.bazel dart_version %s, but rules_dart resolved Dart %s" % (dart_pin, dart_sdk_version))
    ok = not bad
    lines += bad
    lines.append("Dart matches Flutter: %s" % ("yes (%s)" % flutter_dart_version if ok else "NO, %d problem(s)" % len(bad)))
    return lines, ok


def main(argv):
    if len(argv) != 4:
        print("usage: dart_matches_flutter.py <MODULE.bazel> <dart sdk version file> <flutter dart-sdk/version file>",
              file=sys.stderr)
        return 2
    with open(argv[1]) as fh:
        module_text = fh.read()
    lines, ok = verdict(module_text, read_version(argv[2]), read_version(argv[3]))
    print("\n".join(lines))
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main(sys.argv))
