// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'teams_builder_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class TeamsBuilderL10nDe extends TeamsBuilderL10n {
  TeamsBuilderL10nDe([String locale = 'de']) : super(locale);

  @override
  String get teamsBuilderTitle => 'Team gründen';

  @override
  String teamsBuilderStep(int step, int total) {
    return 'Schritt $step von $total';
  }

  @override
  String get teamsBuilderBack => 'Zurück';

  @override
  String get teamsBuilderNext => 'Weiter';

  @override
  String get teamsBuilderCreate => 'Team senden';

  @override
  String get teamsBuilderBlockedHint => 'Fülle das Formular aus, um fortzufahren.';

  @override
  String get teamsBuilderSessionEndedTitle => 'Du bist nicht mehr wie zuvor angemeldet';

  @override
  String get teamsBuilderSessionEndedMessage => 'Das Konto hat sich geändert, deshalb wurde nichts mehr gespeichert.';

  @override
  String get teamsBuilderSaving => 'Team wird gespeichert';

  @override
  String get teamsBuilderNameLabel => 'Teamname';

  @override
  String get teamsBuilderNameRequired => 'Gib etwas ein.';

  @override
  String teamsBuilderNameTooLong(int max) {
    return 'Verwende höchstens $max Zeichen.';
  }

  @override
  String get teamsBuilderNameRefused => 'Das wurde nicht akzeptiert.';

  @override
  String get teamsBuilderMottoLabel => 'Motto';

  @override
  String get teamsBuilderMottoRequired => 'Gib etwas ein.';

  @override
  String teamsBuilderMottoTooLong(int max) {
    return 'Verwende höchstens $max Zeichen.';
  }

  @override
  String get teamsBuilderMottoRefused => 'Das wurde nicht akzeptiert.';
}
