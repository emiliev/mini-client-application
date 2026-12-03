// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'developer_menu_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class DeveloperMenuL10nDe extends DeveloperMenuL10n {
  DeveloperMenuL10nDe([String locale = 'de']) : super(locale);

  @override
  String get developerMenuTitle => 'Entwicklermenü';

  @override
  String get developerMenuRowLatency => 'Backend-Latenz';

  @override
  String get developerMenuRowFailures => 'Eingespeiste Fehler';

  @override
  String get developerMenuRowScenarios => 'Szenarien';
}
