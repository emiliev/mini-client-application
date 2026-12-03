// What the archetype synthesisers share (T-0087): a resource's nouns and the
// names that follow from them, the DTO of its wire shape, and l10n strings.

import 'package:mcgen/src/catalogue/catalogue.dart';
import 'package:mcgen/src/core/naming.dart';

/// A resource's nouns and the type names a feature over it uses.
class Nouns {
  Nouns(this.r);

  final Resource r;

  String get item => r.item;
  String get items => r.items;
  String get itemDe => r.itemDe;
  String get itemsDe => r.itemsDe;

  /// `team` -> `Team`.
  String get pascal => pascalCase(item.replaceAll(' ', '_'));

  /// `team` -> `team` (camel case, for steps' Dart names).
  String get camel => camelCase(item.replaceAll(' ', '_'));
  String get id => '${pascal}Id';
  String get dto => '${pascal}Dto';
  String get imageDto => '$pascal${pascalCase(r.image ?? 'image')}Dto';

  /// "One item" in German, without guessing the article.
  String get oneDe => '1 $itemDe';
}

/// An l10n string map.
Map<String, Object?> str(
  String key,
  String description,
  String en,
  String de,
) => {
  'key': key,
  'description': description,
  'text': {'en': en, 'de': de},
};

/// The DTO of [r]'s wire shape: every field `toJson` writes, in its order,
/// so a contract test's round trip is byte for byte.
Map<String, Object?> dtoEntity(
  Resource r,
  Nouns n, {
  required String doc,
  bool image = true,
}) => {
  'name': n.dto,
  'json': true,
  'doc': doc,
  'fields': [
    {'name': 'id', 'type': 'int'},
    {'name': r.title, 'type': 'String'},
    if (r.image != null && image) {'name': r.image, 'type': n.imageDto},
    for (final f in r.fields) {'name': f.name, 'type': f.type},
  ],
};

/// [text] wrapped at [width] columns.
String wrap(String text, {int width = 76}) {
  final out = <String>[];
  var line = '';
  for (final w in text.split(' ')) {
    if (line.isEmpty) {
      line = w;
    } else if (line.length + 1 + w.length > width) {
      out.add(line);
      line = w;
    } else {
      line = '$line $w';
    }
  }
  if (line.isNotEmpty) out.add(line);
  return out.join('\n');
}
