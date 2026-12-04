// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'discovery_home_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class DiscoveryHomeL10nDe extends DiscoveryHomeL10n {
  DiscoveryHomeL10nDe([String locale = 'de']) : super(locale);

  @override
  String get discoveryHomeTitle => 'Entdecken';

  @override
  String discoveryHomeSectionLoading(String section) {
    return 'Wird geladen: $section';
  }

  @override
  String get discoveryHomeEvents => 'Crossover-Ereignisse';

  @override
  String get discoveryHomeEventsError => 'Ereignisse konnten nicht geladen werden.';

  @override
  String get discoveryHomeEventsEmpty => 'Gerade keine Ereignisse.';

  @override
  String get discoveryHomeIssues => 'Neue Ausgaben';

  @override
  String get discoveryHomeIssuesError => 'Ausgaben konnten nicht geladen werden.';

  @override
  String get discoveryHomeIssuesEmpty => 'Gerade keine Ausgaben.';

  @override
  String get discoveryHomeNews => 'Neueste Nachrichten';

  @override
  String get discoveryHomeNewsError => 'Artikel konnten nicht geladen werden.';

  @override
  String get discoveryHomeNewsEmpty => 'Gerade keine Artikel.';
}
