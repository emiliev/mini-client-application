# T-0029-AC3: scaffold writes step stubs

`tool/gen.sh --scaffold spike/bdd_sample` (exit 0)
```
scaffold: wrote spike/bdd_sample/test/feature/step/i_wave_times.dart
scaffold: wrote spike/bdd_sample/test/feature/step/the_greeting_rows_are.dart
```
### test/feature/step/i_wave_times.dart
```dart
import 'package:flutter_test/flutter_test.dart';

/// Usage: I wave {2} times
Future<void> iWaveTimes(WidgetTester tester, num param1) async {
  throw UnimplementedError();
}
```
### test/feature/step/the_greeting_rows_are.dart
```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:mc_test_steps/data_table.dart' as bdd;

/// Usage: the greeting rows are
Future<void> theGreetingRowsAre(
  WidgetTester tester,
  bdd.DataTable dataTable,
) async {
  throw UnimplementedError();
}
```
- exactly 3 step files: the existing one and the 2 stubs (no stub for shared steps)
- the existing step is unchanged
- a second run writes nothing

## The stubs build under `--config=lint`
`tool/gen.sh spike/bdd_sample`: exit 0
`tool/bazelw build --config=lint //spike/bdd_sample:bdd_test` (dart_analyze + dart_format on the stubs): exit 0
- probe feature, stubs and regenerated files removed; spike/bdd_sample is as before

**PASS T-0029-AC3**
