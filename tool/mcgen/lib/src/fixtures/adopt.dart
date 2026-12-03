// How a hand-written fixture package takes in its generated domains
// (T-0087). `mcgen fixtures` edits four places, idempotently, and
// `--check` reports any of them missing:
// - the barrel exports `src/generated/generated.dart`;
// - the package's fixture-set map (`<short>FixtureSets`) spreads
//   `<short>GeneratedFixtureSets`, so a test registers one map;
// - CONTRACT.md has a generated section between markers, so its "every set
//   is documented" test holds;
// - mc_fixtures_identity's favourite kinds include the generated ones.

import 'dart:io';

import 'package:mcgen/src/catalogue/catalogue.dart';
import 'package:mcgen/src/core/naming.dart';
import 'package:mcgen/src/fixtures/fixtures_gen.dart';
import 'package:path/path.dart' as p;

const contractBegin =
    '<!-- mcgen fixtures: generated domains (T-0087). Do not edit by hand; edit tool/mcgen/catalogue.yaml. -->';
const contractEnd = '<!-- mcgen fixtures: end -->';

/// Root-relative path -> the adopted content of each hand-written file of
/// [pkg] that takes in [resources]. A file that is missing or has no place
/// for the edit is a [CatalogueError].
Map<String, String> adoptPackage(
  String root,
  String pkg,
  List<Resource> resources,
) {
  final short = pkg.replaceFirst('mc_fixtures_', '');
  final out = <String, String>{};
  String read(String rel) {
    final f = File(p.join(root, rel));
    if (!f.existsSync()) throw CatalogueError('$pkg has no $rel');
    return f.readAsStringSync();
  }

  final barrel = 'utility/$pkg/lib/$pkg.dart';
  out[barrel] = _withDirective(
    read(barrel),
    "export 'package:$pkg/src/generated/generated.dart';",
    'export',
  );

  final sets = 'utility/$pkg/lib/src/fixture_sets.dart';
  var text = _withDirective(
    read(sets),
    "import 'package:$pkg/src/generated/generated.dart';",
    'import',
  );
  final mapName = '${camelCase(short)}FixtureSets';
  final spread = '  ...${camelCase(short)}GeneratedFixtureSets,';
  if (!text.contains(spread)) {
    final start = text.indexOf(
      'const Map<String, MockDomain Function()> $mapName = {',
    );
    if (start < 0) throw CatalogueError('$sets declares no const map $mapName');
    final end = text.indexOf('\n};', start);
    text = '${text.substring(0, end)}\n$spread${text.substring(end)}';
  }
  out[sets] = text;

  final contract = 'utility/$pkg/CONTRACT.md';
  out[contract] = _withSection(read(contract), adoptedContract(resources));
  return out;
}

/// mc_fixtures_identity's handler with the generated kinds spread in.
MapEntry<String, String> adoptFavouriteKinds(String root) {
  const rel =
      'utility/mc_fixtures_identity/lib/src/handlers/identity_handlers.dart';
  final f = File(p.join(root, rel));
  if (!f.existsSync()) throw CatalogueError('no $rel');
  var text = f.readAsStringSync();
  const old =
      "const Set<String> favouriteKinds = {'character', 'comic', 'event', 'series'};";
  if (text.contains(old)) {
    text = text.replaceFirst(
      old,
      "const Set<String> favouriteKinds = {\n  'character',\n  'comic',\n  'event',\n  'series',\n  ...generatedFavouriteKinds,\n};",
    );
  } else if (!text.contains('...generatedFavouriteKinds')) {
    throw CatalogueError(
      '$rel: favouriteKinds has a shape `mcgen fixtures` does not know',
    );
  }
  text = _withDirective(
    text,
    "import 'package:mc_fixtures_identity/src/generated/favourite_kinds.dart';",
    'import',
  );
  return MapEntry(rel, text);
}

/// [text] with [directive] among its `import` or `export` directives, in
/// code-unit order of the URIs (`directives_ordering`).
String _withDirective(String text, String directive, String kind) {
  if (text.contains(directive)) return text;
  final uri = RegExp("'([^']+)'").firstMatch(directive)!.group(1)!;
  final lines = text.split('\n');
  final starts = <int>[];
  for (var i = 0; i < lines.length; i++) {
    if (lines[i].startsWith('$kind ')) starts.add(i);
  }
  if (starts.isEmpty)
    throw StateError('no $kind directive to sort "$directive" among');
  for (final i in starts) {
    final other = RegExp("'([^']+)'").firstMatch(lines[i])?.group(1);
    if (other != null &&
        other.startsWith('package:') &&
        other.compareTo(uri) > 0) {
      lines.insert(i, directive);
      return lines.join('\n');
    }
  }
  // After the last directive, which may span lines up to its `;`.
  var last = starts.last;
  while (!lines[last].trimRight().endsWith(';')) {
    last++;
  }
  lines.insert(last + 1, directive);
  return lines.join('\n');
}

String _withSection(String text, String section) {
  final begin = text.indexOf(contractBegin);
  if (begin < 0) {
    return '${text.trimRight()}\n\n$section';
  }
  final end = text.indexOf(contractEnd, begin);
  if (end < 0)
    throw CatalogueError('CONTRACT.md has "$contractBegin" but no end marker');
  final after = text.substring(end + contractEnd.length);
  return '${text.substring(0, begin)}$section${after.startsWith('\n') ? after.substring(1) : after}';
}

/// The generated section of a CONTRACT.md for [resources], with its markers.
String adoptedContract(List<Resource> resources) {
  final b = StringBuffer()
    ..writeln(contractBegin)
    ..writeln('## Generated domains')
    ..writeln()
    ..writeln(
      '`mcgen fixtures` writes these domains from `tool/mcgen/catalogue.yaml` '
      '(`lib/src/generated/`, `fixtures/generated_routes.json`). Every list is '
      'paged (`offset`, `limit` 1 to 100, default 20), filtered by '
      '`<title>StartsWith` (case-insensitive) and ordered by `orderBy` '
      '(`<title>` or `-<title>`, default `<title>`); a detail is `404` '
      '`<item>_not_found` for an unknown id. The data is the same in every run: '
      'no backend seed reaches it.',
    );
  for (final r in resources) {
    final n = FixtureNames(r);
    b
      ..writeln()
      ..writeln('### `${r.name}` (`${n.domain}`)')
      ..writeln()
      ..writeln(
        '${r.doc} ${r.titles.length} records, ids ${r.idBase} to '
        '${r.idBase + r.titles.length - 1} in `${r.title}` order, from '
        '`${r.titles.first}` to `${r.titles.last}`.',
      )
      ..writeln()
      ..writeln('| Route | Answer |')
      ..writeln('|---|---|')
      ..writeln(
        '| `GET /v1/${r.path}` | the page envelope of `${n.record}.toJson()` |',
      )
      ..writeln('| `GET /v1/${r.path}/:id` | one `${n.record}.toJson()` |');
    final create = r.create;
    if (create != null) {
      b.writeln(
        '| `POST /v1/me/${r.path}` | `201` `{id}` (`${create.idPrefix}-1`, ...); '
        '`401` without a bearer; `400` `invalid_<field>` or '
        '`duplicate_${snakeCase(create.fields.first.name)}` with the `parameter` |',
      );
    }
    b
      ..writeln()
      ..writeln(
        'Scenarios: `${r.name}.empty`, `${r.name}.server_error`. '
        'Fixture sets: `${n.defaultSet}`, `${n.emptySet}`.',
      );
  }
  b.writeln(contractEnd);
  return '$b';
}
