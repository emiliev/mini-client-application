// T-0080: `mcgen gen` analyses what it generates (P-129). Form wizard: a
// required flow-state field the state expression does not set (T-0075 review
// round, finding 3), with lint switched off, is an analyzer error in the flow.

import 'package:test/test.dart';

import 'support/analyze_support.dart';

String _edit(String s) => s.replaceFirst('        default: "0"\n', '');

void main() {
  final skip = canAnalyzeRepo ? null : 'the repo root has no pub get';

  test(
    'T-0080-AC1 form_wizard: a required flow-state field no expression '
    'sets, with lint switched off, is an analyzer error',
    () {
      final r = genInRepo(
        'zzanfw',
        specOf('zz_fw_plain', 'zzanfw', edit: _edit),
        unlinted: true,
      );
      expect(r.code, 1, reason: '$r');
      expect(r.err, contains('mcgen gen: the analyzer found '));
      expect(
        r.err,
        matches(
          RegExp(
            r"zzanfw: lib/src/flow/zzanfw_flow_state\.dart:1:1: error generator_failed: .*The parameter `step` .* non-nullable but is neither required nor marked with @Default",
            dotAll: true,
          ),
        ),
      );
    },
    skip: skip,
    tags: generatorsTag,
  );

  test('T-0080-AC1 form_wizard: with lint on, the same spec fails at lint', () {
    final r = genInRepo(
      'zzanfwl',
      specOf('zz_fw_plain', 'zzanfwl', edit: _edit),
    );
    expect(r.code, 1, reason: '$r');
    expect(r.err, contains('the flow state requires "step"'));
    expect(r.err, isNot(contains('the analyzer found')));
  }, skip: skip);
}
