import 'dart:convert';
import 'dart:io';

import 'package:mc_gen/src/bdd/suite_deps.dart';
import 'package:path/path.dart' as p;
import 'package:test/test.dart';

/// T-0094 OPT 3: a hand-written BUILD file must list the split test libraries
/// the generated BDD suite imports; the check names what to add.
void main() {
  const generated =
      "import 'package:flutter_test/flutter_test.dart';\n"
      "import 'package:mc_test_steps/assertions/i_see.dart';\n"
      "import 'package:mc_test_steps/assertions/nothing_overflows.dart';\n"
      "import 'package:mc_test_utils/session.dart';\n"
      "import './step/i_open_the_greeting.dart';\n";
  final outputs = {
    'test/feature/greeting_browse_test.dart': utf8.encode(generated),
    'test/feature/bdd_test_main.dart': utf8.encode(
      "import 'package:mc_test_steps/interaction/i_tap.dart';\n",
    ),
  };
  const build = '''
_DEPS = [
    "//utility/mc_test_utils:session",
]

flutter_test(
    name = "other_test",
    deps = ["//utility/mc_test_steps:nothing_overflows"],
)

mc_bdd_tests(
    name = "bdd_test",
    deps = _DEPS + [
        "//utility/mc_test_steps:i_see",
    ],
)
''';

  test('T-0094-AC5: "Then nothing overflows" added to a feature that did not '
      'use it: the hand-written suite misses //utility/mc_test_steps:'
      'nothing_overflows', () {
    // Named by another target only: still missing from the suite.
    expect(missingSuiteDeps(build, outputs), {
      '//utility/mc_test_steps:nothing_overflows': [
        'test/feature/greeting_browse_test.dart',
      ],
    });
  });

  test('T-0094-AC5: the suite\'s list variables count; the suite main is no '
      'generated test of a feature', () {
    expect(suiteDepsText(build), contains('//utility/mc_test_utils:session'));
    expect(suiteDepsText(build), isNot(contains('other_test')));
  });

  test('T-0094-AC5: only hand-written BUILD files are checked, with a line '
      'naming the label to add', () {
    final root = Directory.systemTemp.createTempSync('mc-suite-deps-');
    try {
      for (final dir in ['spike/s', 'feature/f/f']) {
        File(p.join(root.path, dir, 'BUILD.bazel'))
          ..parent.createSync(recursive: true)
          ..writeAsStringSync(build);
      }
      expect(suiteDepProblems(root.path, 'feature/f/f', outputs), isEmpty);
      expect(suiteDepProblems(root.path, 'spike/s', outputs), [
        'MISSING_DEP spike/s/BUILD.bazel: add '
            '"//utility/mc_test_steps:nothing_overflows" to the deps of '
            'mc_bdd_tests(name = "bdd_test") (imported by '
            'test/feature/greeting_browse_test.dart; the BUILD file is '
            'hand-written, so mcgen buildgen does not add it)',
      ]);
    } finally {
      root.deleteSync(recursive: true);
    }
  });
}
