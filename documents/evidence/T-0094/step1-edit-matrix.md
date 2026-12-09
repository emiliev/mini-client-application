# Edit matrix on B3 (`test //...`), counts only

| edit | what | test actions re-run | floor (depend on the file) | ideal (could observe) | library compiles | test entry compiles | links | spawns | re-runs outside the floor |
|---|---|---|---|---|---|---|---|---|---|
| E01 | leaf body | 20 | 22 | 19 | 1 | 0 | 21 | 44 | 0 |
| E02 | leaf API | 20 | 22 | 19 | 2 | 5 | 21 | 73 | 0 |
| E03 | core body | 323 | 331 | 323 | 1 | 0 | 331 | 660 | 0 |
| E04 | core API | 323 | 331 | 323 | 88 | 61 | 331 | 1263 | 0 |
| E07 | freezed field | 21 | 22 | 20 | 1 | 5 | 21 | 73 | 0 |
| E09 | l10n string | 20 | 22 | 19 | 1 | 0 | 21 | 44 | 0 |
| E11 | asset | 174 | 219 | n/a | 0 | 0 | 0 | 393 | 0 |
| E13 | BDD scenario | 7 | 7 | 1 | 0 | 1 | 1 | 11 | 0 |
| E20 | mid body | 168 | 171 | 167 | 1 | 0 | 170 | 344 | 0 |
| E21 | mid API | 168 | 171 | 167 | 41 | 16 | 170 | 622 | 0 |
| E22 | fixture data | 1 | 259 | 250 | 1 | 0 | 0 | 7 | 0 |
| E23 | test utility | 216 | 227 | 216 | 1 | 0 | 227 | 446 | 0 |
| E24 | test step | 108 | 109 | 108 | 1 | 0 | 109 | 220 | 0 |
| E25 | wiring body | 19 | 19 | 19 | 1 | 0 | 19 | 41 | 0 |
| E26 | BUILD file | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

Ideal: E01: importers of the changed Dart files; E02: importers of the changed Dart files; E03: importers of the changed Dart files; E04: importers of the changed Dart files; E07: importers of the changed Dart files (regenerated); E09: importers of the changed Dart files (regenerated); E11: data: the tests that list it; who reads it at run time is not analysed; E13: importers of the changed Dart files (regenerated); E20: importers of the changed Dart files; E21: importers of the changed Dart files; E22: importers of the changed Dart files; E23: importers of the changed Dart files; E24: importers of the changed Dart files; E25: importers of the changed Dart files; E26: a BUILD file is no input of an action.
