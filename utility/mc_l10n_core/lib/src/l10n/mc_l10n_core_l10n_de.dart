// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'mc_l10n_core_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class McL10nCoreL10nDe extends McL10nCoreL10n {
  McL10nCoreL10nDe([String locale = 'de']) : super(locale);

  @override
  String get commonOk => 'OK';

  @override
  String get commonCancel => 'Abbrechen';

  @override
  String get commonRetry => 'Erneut versuchen';

  @override
  String get commonClose => 'Schließen';

  @override
  String get errorGeneric => 'Etwas ist schiefgelaufen.';

  @override
  String get errorNetwork => 'Keine Verbindung. Prüfe dein Netzwerk und versuche es erneut.';

  @override
  String get errorTimeout => 'Die Anfrage hat zu lange gedauert. Bitte versuche es erneut.';

  @override
  String get errorServer => 'Auf dem Server ist ein Fehler aufgetreten. Bitte versuche es später erneut.';
}
