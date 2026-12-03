// A small deterministic YAML writer for synthesised specs (T-0087). Maps keep
// their insertion order; a map or list whose items are all scalars is
// written in flow style when it fits on one line, so a spec reads like the
// hand-written probes. Strings are quoted only when a plain scalar would read
// differently.

import 'dart:convert';

/// A string written as a literal block (`|-`), for multi-line text.
class Block {
  const Block(this.text);

  final String text;
}

/// [value] (maps, lists, strings, ints, bools, [Block]s) as a YAML document
/// body, after [comment] lines.
String toYaml(Map<String, Object?> value, {List<String> comment = const []}) {
  final out = StringBuffer();
  for (final c in comment) {
    out.writeln(c.isEmpty ? '#' : '# $c');
  }
  _map(value, 0, out, topLevel: true);
  return '$out';
}

const _width = 110;

final _plain = RegExp(
  r"^[A-Za-z_][A-Za-z0-9 _.()/'’–!?-]*[A-Za-z0-9_.)’'!?]$|^[A-Za-z]$",
);
const _reserved = {
  'true', 'false', 'yes', 'no', 'on', 'off', 'null', 'y', 'n', //
  'True', 'False', 'Yes', 'No', 'On', 'Off', 'Null', 'Y', 'N',
};

/// [s] as a YAML scalar.
String scalar(Object? s) {
  if (s is int || s is bool) return '$s';
  if (s == null) return 'null';
  final text = '$s';
  if (_plain.hasMatch(text) && !_reserved.contains(text)) return text;
  return jsonEncode(text);
}

bool _isScalar(Object? v) => v is String || v is int || v is bool || v == null;

String? _flow(Object? v) {
  if (v is Map<String, Object?>) {
    if (!v.values.every(_isScalar)) return null;
    return '{${[for (final e in v.entries) '${e.key}: ${scalar(e.value)}'].join(', ')}}';
  }
  if (v is List<Object?>) {
    if (!v.every(_isScalar)) return null;
    return '[${v.map(scalar).join(', ')}]';
  }
  return null;
}

void _map(
  Map<String, Object?> m,
  int indent,
  StringBuffer out, {
  bool topLevel = false,
  bool firstInline = false,
}) {
  var first = true;
  for (final e in m.entries) {
    final pad = (first && firstInline) ? '' : ' ' * indent;
    first = false;
    if (topLevel && e.value is _Gap) {
      out.writeln();
      continue;
    }
    _entry(pad, e.key, e.value, indent, out);
  }
}

void _entry(String pad, String key, Object? v, int indent, StringBuffer out) {
  if (v is Block) {
    out.writeln('$pad$key: |-');
    for (final line in v.text.split('\n')) {
      out.writeln(line.isEmpty ? '' : '${' ' * (indent + 2)}$line');
    }
    return;
  }
  if (_isScalar(v)) {
    out.writeln('$pad$key: ${scalar(v)}');
    return;
  }
  final flow = _flow(v);
  if (flow != null && pad.length + key.length + 2 + flow.length <= _width) {
    out.writeln('$pad$key: $flow');
    return;
  }
  out.writeln('$pad$key:');
  if (v is Map<String, Object?>) {
    _map(v, indent + 2, out);
  } else if (v is List<Object?>) {
    _list(v, indent + 2, out);
  }
}

void _list(List<Object?> l, int indent, StringBuffer out) {
  for (final item in l) {
    final pad = ' ' * indent;
    if (item is Block) {
      out.writeln('$pad- |-');
      for (final line in item.text.split('\n')) {
        out.writeln(line.isEmpty ? '' : '${' ' * (indent + 2)}$line');
      }
      continue;
    }
    if (_isScalar(item)) {
      out.writeln('$pad- ${scalar(item)}');
      continue;
    }
    final flow = _flow(item);
    if (flow != null && pad.length + 2 + flow.length <= _width) {
      out.writeln('$pad- $flow');
      continue;
    }
    if (item is Map<String, Object?>) {
      out.write('$pad- ');
      _map(item, indent + 2, out, firstInline: true);
    } else if (item is List<Object?>) {
      out.writeln('$pad-');
      _list(item, indent + 2, out);
    }
  }
}

/// A blank line between top-level keys (its key is ignored).
class _Gap {
  const _Gap();
}

/// Put `gap(n)` as a top-level value to write an empty line there.
const Object gap = _Gap();
