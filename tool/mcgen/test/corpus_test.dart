// T-0080 (P-129): the regression corpus. Every review round of the archetype
// tasks (T-0072 .. T-0078) found specs that lint passed and that generated
// code that did not compile. Where lint now catches such a spec, the table
// below proves it does (before any analysis runs); the specs lint cannot see
// are in analyze_sc/st/fw_test.dart, run with a lint test double so that only
// the analyzer can catch them. The same file holds the unit tests of the
// helpers the analysis uses.

import 'dart:convert';
import 'dart:io';

import 'package:mcgen/src/analyze/roles.dart';
import 'package:mcgen/src/analyze/stubs.dart';
import 'package:path/path.dart' as p;
import 'package:test/test.dart';

import 'support/analyze_support.dart';
import 'support/support.dart';

/// (round, case, fixture, edit, what lint says).
final _lintCatches =
    <(String, String, String, String Function(String), String)>[
      (
        'T-0072',
        'a spec naming an entity that does not exist',
        'zz_sc_probe',
        (s) => s.replaceFirst('entity: Issue\n', 'entity: Gadget\n'),
        'no entity "Gadget" in entities',
      ),
      (
        'T-0072',
        'a DTO that is not one',
        'zz_sc_probe',
        (s) => s.replaceFirst('dto: IssueDto\n', 'dto: Issue\n'),
        'must be a DTO: add `json: true`',
      ),
      (
        'T-0072',
        'a navigator with no requestSignIn',
        'zz_sc_plain',
        (s) => s.replaceFirst(
          'outbound: ["requestSignIn() -> bool"]',
          'outbound: []',
        ),
        'requestSignIn() -> bool',
      ),
      (
        'T-0075',
        'a required flow state field no expression sets',
        'zz_fw_plain',
        (s) => s.replaceFirst('        default: "0"\n', ''),
        'the flow state requires "step"',
      ),
      (
        'T-0077',
        'a flow state field that is not nullable and has no default',
        'zz_st_choices',
        (s) => s.replaceFirst(
          '  pages:\n',
          '  flow_state:\n    fields:\n      - {name: open, type: bool}\n  pages:\n',
        ),
        'field "open" is not nullable and has no default',
      ),
      (
        'T-0077',
        'a requestSignIn that returns void',
        'zz_st_choices',
        (s) => s.replaceFirst(
          '"requestSignIn() -> bool"',
          '"requestSignIn() -> void"',
        ),
        'requestSignIn must be `requestSignIn() -> bool`',
      ),
      (
        'T-0077',
        'a choice listed twice',
        'zz_st_choices',
        (s) => s.replaceFirst(
          '[theme_mode, density]',
          '[theme_mode, density, theme_mode]',
        ),
        'choice "theme_mode" is listed twice',
      ),
    ];

void main() {
  final skip = canAnalyzeRepo ? null : 'the repo root has no pub get';

  group('T-0080-AC3 corpus: lint catches the review-round specs, before '
      'any analysis', () {
    for (var i = 0; i < _lintCatches.length; i++) {
      final (round, name, fixture, edit, says) = _lintCatches[i];
      test('$round: $name', () {
        final module = 'zzcorp$i';
        final r = genInRepo(module, specOf(fixture, module, edit: edit));
        expect(r.code, 1, reason: '$r');
        expect(r.err, contains(says), reason: '$r');
        expect(r.err, isNot(contains('the analyzer found')), reason: '$r');
      }, skip: skip);
    }
  });

  group('T-0080-AC1 roles: a generated file maps to the spec part it is '
      'rendered from', () {
    test('a path of an archetype, a common path, and an unknown one', () {
      expect(
        roleOf('section_detail', 'lib/src/navigator/x_navigator.dart'),
        'navigator',
      );
      expect(roleOf('settings', 'lib/src/l10n/x.arb'), 'l10n.strings');
      expect(roleOf('settings', 'features/a.feature'), 'bdd');
      expect(roleOf('settings', 'nothing/here.txt'), isNull);
    });
  });

  group('T-0080-AC1 the gen-l10n stand-in carries the signatures the '
      'analyzer needs', () {
    test('getters, methods with ordered typed parameters, and no @ keys', () {
      final dir = Directory.systemTemp.createTempSync('mcgen-l10n-stub');
      addTearDown(() => dir.deleteSync(recursive: true));
      File(p.join(dir.path, 'l10n.yaml')).writeAsStringSync(
        'arb-dir: lib/l10n\n'
        'template-arb-file: x_en.arb\n'
        'output-localization-file: x_l10n.dart\n'
        'output-class: XL10n\n',
      );
      Directory(p.join(dir.path, 'lib/l10n')).createSync(recursive: true);
      File(p.join(dir.path, 'lib/l10n/x_en.arb')).writeAsStringSync(
        jsonEncode({
          '@@locale': 'en',
          'title': 'Title',
          'count': '{name} has {n} items',
          '@count': {
            'placeholders': {
              'n': {'type': 'int'},
              'name': {'type': 'String'},
            },
          },
        }),
      );
      final (path, text) = l10nStub(dir.path)!;
      expect(path, 'lib/l10n/x_l10n.dart');
      expect(text, contains('abstract class XL10n'));
      expect(text, contains('String get title;'));
      expect(text, contains('String count(String name, int n);'));
      expect(text, isNot(contains('@@locale')));
    });
  });
}
