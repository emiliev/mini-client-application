// On the real workspace: pairs (x, y) of packages with generator work where y is a
// transitive first-party dependency of x but runs in the same level as x or later.
import 'package:mc_gen/src/gen.dart';
import 'package:mc_gen/src/workspace.dart';
import 'package:path/path.dart' as p;

void main(List<String> args) {
  final root = args.single;
  final all = loadWorkspace(root);
  final byName = {for (final x in all) x.name: x};
  final work = [
    for (final x in all)
      if (needsOf(p.join(root, x.dir)).any ||
          committedOutputs(p.join(root, x.dir)).isNotEmpty)
        x,
  ];
  final lv = levels(work);
  final levelOf = {
    for (var i = 0; i < lv.length; i++)
      for (final x in lv[i]) x.name: i,
  };
  Set<String> closure(Package x, [Set<String>? seen]) {
    seen ??= {};
    for (final d in x.deps) {
      if (seen.add(d) && byName[d] != null) closure(byName[d]!, seen);
    }
    return seen;
  }

  print('members ${all.length}, with generator work ${work.length}, levels ${lv.length}');
  var bad = 0;
  for (final x in work) {
    for (final y in closure(x)) {
      if (levelOf.containsKey(y) && levelOf[y]! >= levelOf[x.name]!) {
        bad++;
        print('ORDER ${x.dir} (level ${levelOf[x.name]}) depends transitively on $y (level ${levelOf[y]}), not direct: ${!x.deps.contains(y)}');
      }
    }
  }
  print('misordered pairs: $bad');
}
