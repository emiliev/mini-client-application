// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'comics_filter_picker_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class ComicsFilterPickerL10nDe extends ComicsFilterPickerL10n {
  ComicsFilterPickerL10nDe([String locale = 'de']) : super(locale);

  @override
  String get comicsFilterPickerTitle => 'Comics filtern';

  @override
  String comicsFilterPickerStep(int step, int total) {
    return 'Schritt $step von $total';
  }

  @override
  String get comicsFilterPickerBack => 'Zurück';

  @override
  String get comicsFilterPickerNext => 'Weiter';

  @override
  String get comicsFilterPickerCreate => 'Filter senden';

  @override
  String get comicsFilterPickerBlockedHint => 'Fülle das Formular aus, um fortzufahren.';

  @override
  String get comicsFilterPickerSessionEndedTitle => 'Du bist nicht mehr wie zuvor angemeldet';

  @override
  String get comicsFilterPickerSessionEndedMessage => 'Das Konto hat sich geändert, deshalb wurde nichts mehr gespeichert.';

  @override
  String get comicsFilterPickerSaving => 'Filter wird gespeichert';

  @override
  String get comicsFilterPickerNameLabel => 'Filtername';

  @override
  String get comicsFilterPickerNameRequired => 'Gib etwas ein.';

  @override
  String comicsFilterPickerNameTooLong(int max) {
    return 'Verwende höchstens $max Zeichen.';
  }

  @override
  String get comicsFilterPickerNameRefused => 'Das wurde nicht akzeptiert.';

  @override
  String get comicsFilterPickerFormatLabel => 'Format';

  @override
  String get comicsFilterPickerFormatRequired => 'Gib etwas ein.';

  @override
  String comicsFilterPickerFormatTooLong(int max) {
    return 'Verwende höchstens $max Zeichen.';
  }

  @override
  String get comicsFilterPickerFormatRefused => 'Das wurde nicht akzeptiert.';
}
