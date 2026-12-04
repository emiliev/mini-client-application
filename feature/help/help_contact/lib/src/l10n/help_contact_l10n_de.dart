// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'help_contact_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class HelpContactL10nDe extends HelpContactL10n {
  HelpContactL10nDe([String locale = 'de']) : super(locale);

  @override
  String get helpContactTitle => 'Support kontaktieren';

  @override
  String helpContactStep(int step, int total) {
    return 'Schritt $step von $total';
  }

  @override
  String get helpContactBack => 'Zurück';

  @override
  String get helpContactNext => 'Weiter';

  @override
  String get helpContactCreate => 'Anfrage senden';

  @override
  String get helpContactBlockedHint => 'Fülle das Formular aus, um fortzufahren.';

  @override
  String get helpContactSessionEndedTitle => 'Du bist nicht mehr wie zuvor angemeldet';

  @override
  String get helpContactSessionEndedMessage => 'Das Konto hat sich geändert, deshalb wurde nichts mehr gespeichert.';

  @override
  String get helpContactSaving => 'Anfrage wird gespeichert';

  @override
  String get helpContactSubjectLabel => 'Betreff';

  @override
  String get helpContactSubjectRequired => 'Gib etwas ein.';

  @override
  String helpContactSubjectTooLong(int max) {
    return 'Verwende höchstens $max Zeichen.';
  }

  @override
  String get helpContactSubjectRefused => 'Das wurde nicht akzeptiert.';

  @override
  String get helpContactMessageLabel => 'Nachricht';

  @override
  String get helpContactMessageRequired => 'Gib etwas ein.';

  @override
  String helpContactMessageTooLong(int max) {
    return 'Verwende höchstens $max Zeichen.';
  }

  @override
  String get helpContactMessageRefused => 'Das wurde nicht akzeptiert.';
}
