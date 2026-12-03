// levels() over the packages `_generate` keeps (only those with generator work):
// a -> b -> c, where b generates nothing, so b is filtered out before levels().
import 'package:mc_gen/src/workspace.dart';

void main() {
  final a = Package(name: 'a', dir: 'a', deps: {'b'}, languageVersion: '3.13');
  final b = Package(name: 'b', dir: 'b', deps: {'c'}, languageVersion: '3.13');
  final c = Package(name: 'c', dir: 'c', deps: {}, languageVersion: '3.13');
  print('all three: ${levels([a, b, c])}');
  print('b filtered out (no generator work), as _generate does: ${levels([a, c])}');
}
