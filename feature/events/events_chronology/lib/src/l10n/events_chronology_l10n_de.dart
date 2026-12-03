// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'events_chronology_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class EventsChronologyL10nDe extends EventsChronologyL10n {
  EventsChronologyL10nDe([String locale = 'de']) : super(locale);

  @override
  String get eventsChronologyTitle => 'Chronologie';

  @override
  String get eventsChronologyLoading => 'Ereignisse werden geladen';

  @override
  String get eventsChronologyEmptyTitle => 'Noch keine Ereignisse';

  @override
  String get eventsChronologyEmptyMessage => 'Neue Ereignisse erscheinen hier.';

  @override
  String get eventsChronologyErrorTitle => 'Ereignisse konnten nicht geladen werden';

  @override
  String get eventsChronologyLoadMoreFailed => 'Weitere Ereignisse konnten nicht geladen werden.';

  @override
  String get eventsChronologyPreviewOpenDetails => 'Details öffnen';
}
