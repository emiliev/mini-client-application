// T-0080: `mcgen gen` analyses what it generates (P-129). Settings: two lint
// gaps (a flow state field with no default; a string the skeleton page reads
// that the ARB lacks, which the gen-l10n stand-in reports as an undefined
// getter), with lint switched off, are analyzer errors.

import 'package:test/test.dart';

import 'support/analyze_support.dart';

String _flowState(String s) => s.replaceFirst(
  '  pages:\n',
  '  flow_state:\n    fields:\n      - {name: open, type: bool}\n  pages:\n',
);

void main() {
  final skip = canAnalyzeRepo ? null : 'the repo root has no pub get';

  test(
    'T-0080-AC1 settings: a flow state field with no default, with lint '
    'switched off, is a missing argument in the flow, named by its file '
    'and the spec role',
    () {
      final r = genInRepo(
        'zzanst',
        specOf('zz_st_choices', 'zzanst', edit: _flowState),
        unlinted: true,
      );
      expect(r.code, 1, reason: '$r');
      expect(
        r.err,
        matches(
          RegExp(
            r"zzanst: lib/src/flow/zzanst_flow\.dart:\d+:\d+: error missing_required_argument: .*'open' .* \[spec: options\.",
          ),
        ),
      );
    },
    skip: skip,
    tags: generatorsTag,
  );

  test(
    'T-0080-AC1 settings: a string the page reads and the ARB lacks is an '
    'undefined getter on the l10n class',
    () {
      final r = genInRepo(
        'zzanstx',
        specOf(
          'zz_st_choices',
          'zzanstx',
          edit: (s) => s.replaceFirst(
            '    - {key: zzStChoicesThemeDark, description: Theme mode - always dark., text: {en: Dark, de: Dunkel}}\n',
            '',
          ),
        ),
        unlinted: true,
      );
      expect(r.code, 1, reason: '$r');
      expect(
        r.err,
        matches(
          RegExp(
            r"zzanstx: lib/src/presentation/page/choices_page\.dart:\d+:\d+: error undefined_getter: .*zzStChoicesThemeDark",
          ),
        ),
      );
    },
    skip: skip,
    tags: generatorsTag,
  );

  test('T-0080-AC1 settings: with lint on, the same specs fail at lint', () {
    final r = genInRepo(
      'zzanstl',
      specOf('zz_st_choices', 'zzanstl', edit: _flowState),
    );
    expect(r.code, 1, reason: '$r');
    expect(r.err, contains('is not nullable and has no default'));
    expect(r.err, isNot(contains('the analyzer found')));
  }, skip: skip);
}
