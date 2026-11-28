// Carrying a human's prose over into a Dart file wire regenerates (T-0079,
// ADR-0018 amendment), as buildgen carries a BUILD file's comments: wire
// writes the code, the file on disk keeps
//   - its leading comment block (the header above the first directive);
//   - the doc comment of every declaration wire writes again, matched by
//     the declaration's own line;
//   - the body of each keep region (ADR-0016) wire writes again.
//
// Wire emits a one-line placeholder `/// «doc»` above each declaration it
// documents (or `/// «doc:default text»` with a default). After the pinned
// formatter has laid the code out, [carryProse] replaces each placeholder by
// the doc of the same declaration in the file on disk, else by the default,
// else by nothing.

const docPlaceholder = '// «doc»';

/// A placeholder whose default is [text] (one line or several, `///`-less).
String docDefault(String text) => '// «doc:${text.replaceAll('\n', '«nl»')}»';

final _placeholder = RegExp(r'^(\s*)// «doc(?::(.*))?»$');

bool _isAnnotationStart(String l) => l.trimLeft().startsWith('@');

/// What a declaration line declares (`class A`, `get routes`, `name`), or
/// null for a line that declares nothing wire documents.
String? declKey(String line) {
  final t = line.trim();
  if (t.isEmpty || t.startsWith('//') || t.startsWith('@')) return null;
  final kind = RegExp(r'\b(class|mixin|enum|typedef|get|set)\s+(\w+)')
      .firstMatch(t);
  if (kind != null) return '${kind[1]} ${kind[2]}';
  final name = RegExp(r'(\w+)\s*(?:\(|=>|=|;)').firstMatch(t);
  return name?[1];
}

int _depth(String l) {
  var d = 0;
  var inString = false;
  String? quote;
  for (var i = 0; i < l.length; i++) {
    final c = l[i];
    if (inString) {
      if (c == '\\') {
        i++;
      } else if (c == quote) {
        inString = false;
      }
      continue;
    }
    if (c == "'" || c == '"') {
      inString = true;
      quote = c;
    } else if ('([{'.contains(c)) {
      d++;
    } else if (')]}'.contains(c)) {
      d--;
    }
  }
  return d;
}

/// The index of the declaration line after the annotations that start at
/// [from] (the line itself when it is no annotation).
int _declAfter(List<String> lines, int from) {
  var i = from;
  while (i < lines.length && _isAnnotationStart(lines[i])) {
    var depth = _depth(lines[i]);
    i++;
    while (depth > 0 && i < lines.length) {
      depth += _depth(lines[i]);
      i++;
    }
  }
  return i;
}

/// The `///` lines directly above the annotations of the declaration at
/// [decl] in [lines].
List<String> _docAbove(List<String> lines, int decl) {
  var top = decl;
  // Walk up over the declaration's annotations (one or several, each one or
  // several lines): stop at a doc, a blank line or the end of something.
  while (top > 0) {
    final l = lines[top - 1];
    final t = l.trim();
    if (t.isEmpty ||
        t.startsWith('///') ||
        t.endsWith(';') ||
        t.endsWith('{') ||
        t == '}') {
      break;
    }
    top--;
  }
  final doc = <String>[];
  var i = top - 1;
  while (i >= 0 && lines[i].trimLeft().startsWith('///')) {
    doc.insert(0, lines[i]);
    i--;
  }
  return doc;
}

/// The leading `//` comment block of [dart] (before its first directive),
/// with the blank line after it, or null.
String? leadingComment(String dart) {
  final lines = dart.split('\n');
  var i = 0;
  while (i < lines.length &&
      lines[i].startsWith('//') &&
      !lines[i].startsWith('///')) {
    i++;
  }
  if (i == 0) return null;
  final block = lines.sublist(0, i).join('\n');
  final blank = i < lines.length && lines[i].trim().isEmpty;
  return blank ? '$block\n\n' : '$block\n';
}

/// [generated] (formatted, with placeholders) with the prose of [existing].
String carryProse(String generated, String? existing, {String? header}) {
  final old = existing?.split('\n') ?? const <String>[];
  final out = <String>[];
  final lines = generated.split('\n');
  var searchFrom = 0;
  for (var i = 0; i < lines.length; i++) {
    final m = _placeholder.firstMatch(lines[i]);
    if (m == null) {
      out.add(lines[i]);
      continue;
    }
    final indent = m.group(1)!;
    final decl = _declAfter(lines, i + 1);
    List<String>? doc;
    if (decl < lines.length && old.isNotEmpty) {
      final want = lines[decl];
      // The same declaration line, searched from the last match on so that
      // two equal lines (`@override` members) pair up in order.
      var at = -1;
      for (var j = searchFrom; j < old.length; j++) {
        if (old[j] == want) {
          at = j;
          break;
        }
      }
      if (at < 0) at = old.indexOf(want);
      // Else the same declaration by name (its code changed: a getter that
      // lists one more library, a signature with one more parameter).
      final key = declKey(want);
      if (at < 0 && key != null) {
        for (final from in [searchFrom, 0]) {
          for (var j = from; j < old.length && at < 0; j++) {
            if (declKey(old[j]) == key) at = j;
          }
          if (at >= 0) break;
        }
      }
      if (at >= 0) searchFrom = at + 1;
      if (at >= 0) {
        final d = _docAbove(old, at);
        if (d.isNotEmpty) doc = d;
      }
    }
    doc ??= m.group(2) == null
        ? const []
        : [
            for (final l in m.group(2)!.split('«nl»'))
              l.isEmpty ? '$indent///' : '$indent/// $l',
          ];
    out.addAll(doc);
  }
  var text = _carryKeeps(out.join('\n'), existing);
  // A doc block after a declaration is set off by a blank line, as the
  // formatter's input had it (fields and members wire writes back to back).
  final fixed = <String>[];
  final all = text.split('\n');
  for (var i = 0; i < all.length; i++) {
    final l = all[i];
    if (l.trimLeft().startsWith('///') &&
        fixed.isNotEmpty &&
        fixed.last.trim().isNotEmpty &&
        !fixed.last.trimLeft().startsWith('///') &&
        !fixed.last.trimRight().endsWith('{') &&
        !fixed.last.trimLeft().startsWith('//')) {
      fixed.add('');
    }
    fixed.add(l);
  }
  text = fixed.join('\n');
  final h = existing == null ? header : (leadingComment(existing) ?? '');
  if (h != null && h.isNotEmpty && !text.startsWith(h)) {
    text = '$h$text';
  }
  return text;
}

/// [text] with each keep region's body taken from [existing] when it has
/// the region (ADR-0016's markers, `// mcgen:keep <id>` … `// mcgen:end <id>`).
String _carryKeeps(String text, String? existing) {
  if (existing == null) return text;
  final bodies = <String, List<String>>{};
  final old = existing.split('\n');
  for (var i = 0; i < old.length; i++) {
    final m = RegExp(r'^\s*// mcgen:keep (\S+)$').firstMatch(old[i]);
    if (m == null) continue;
    final end = old.indexWhere(
      (l) =>
          RegExp('^\\s*// mcgen:end ${RegExp.escape(m.group(1)!)}\$')
              .hasMatch(l),
      i + 1,
    );
    if (end > i) bodies[m.group(1)!] = old.sublist(i + 1, end);
  }
  if (bodies.isEmpty) return text;
  final lines = text.split('\n');
  final out = <String>[];
  for (var i = 0; i < lines.length; i++) {
    out.add(lines[i]);
    final m = RegExp(r'^\s*// mcgen:keep (\S+)$').firstMatch(lines[i]);
    if (m == null || !bodies.containsKey(m.group(1))) continue;
    final end = lines.indexWhere(
      (l) =>
          RegExp('^\\s*// mcgen:end ${RegExp.escape(m.group(1)!)}\$')
              .hasMatch(l),
      i + 1,
    );
    if (end < 0) continue;
    out.addAll(bodies[m.group(1)]!);
    i = end - 1;
  }
  return out.join('\n');
}
