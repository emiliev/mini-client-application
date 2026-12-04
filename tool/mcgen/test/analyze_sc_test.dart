// T-0080: `mcgen gen` analyses what it generates (P-129). Section detail: a
// clean spec passes, `--no-analyze` and exemplars skip the step, and a lint
// gap (a navigator with no `requestSignIn`, with lint switched off) is an
// analyzer error that names the module, the file, the line and the spec role.

import 'package:test/test.dart';

import 'support/analyze_support.dart';

void main() {
  final skip = canAnalyzeRepo ? null : 'the repo root has no pub get';

  test(
    'T-0080-AC1 a clean spec is analysed, and passes',
    () {
      final r = genInRepo('zzansok', specOf('zz_sc_plain', 'zzansok'));
      expect(r.code, 0, reason: '$r');
      expect(r.out, contains('mcgen gen: analysed 1 module(s) in '));
    },
    skip: skip,
    tags: generatorsTag,
  );

  test('T-0080-AC2 --no-analyze skips the analysis', () {
    final r = genInRepo(
      'zzansoff',
      specOf('zz_sc_plain', 'zzansoff'),
      extra: ['--no-analyze'],
    );
    expect(r.code, 0, reason: '$r');
    expect(r.out, isNot(contains('analysed')));
  }, skip: skip);

  test('T-0080-AC2 gen --check does not analyse', () {
    final check = genInRepo(
      'zzanschk',
      specOf('zz_sc_plain', 'zzanschk'),
      extra: ['--check'],
    );
    expect(check.out, isNot(contains('analysed')), reason: '$check');
  }, skip: skip);

  test(
    'T-0080-AC1 section_detail: a navigator without requestSignIn, with '
    'lint switched off, is an analyzer error naming the module, the file, '
    'the line and the spec role',
    () {
      final spec = specOf(
        'zz_sc_plain',
        'zzansdet',
        edit: (s) => s.replaceFirst(
          'outbound: ["requestSignIn() -> bool"]',
          'outbound: []',
        ),
      );
      final r = genInRepo('zzansdet', spec, unlinted: true);
      expect(r.code, 1, reason: '$r');
      expect(r.err, contains('mcgen gen: the analyzer found '));
      expect(
        r.err,
        matches(
          RegExp(
            r'zzansdet: lib/src/presentation/bloc/ticket_favourite_bloc\.dart:\d+:\d+: error undefined_method: .*requestSignIn.* \[spec: options\.',
          ),
        ),
      );
      expect(
        r.err,
        contains(
          'feature/zz_probe/zzansdet/mcgen.yaml: a spec that lints clean',
        ),
      );
    },
    skip: skip,
    tags: generatorsTag,
  );

  test('T-0080-AC1 the same spec with lint on fails at lint, before any '
      'analysis', () {
    final spec = specOf(
      'zz_sc_plain',
      'zzanslint',
      edit: (s) => s.replaceFirst(
        'outbound: ["requestSignIn() -> bool"]',
        'outbound: []',
      ),
    );
    final r = genInRepo('zzanslint', spec);
    expect(r.code, 1, reason: '$r');
    expect(r.err, contains('requestSignIn() -> bool'));
    expect(r.err, isNot(contains('the analyzer found')));
  }, skip: skip);
}
