// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'events_list_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class EventsListL10nDe extends EventsListL10n {
  EventsListL10nDe([String locale = 'de']) : super(locale);

  @override
  String get eventsListTitle => 'Ereignisse';

  @override
  String get eventsListLoading => 'Ereignisse werden geladen';

  @override
  String get eventsListEmptyTitle => 'Noch keine Ereignisse';

  @override
  String get eventsListEmptyMessage => 'Neue Ereignisse erscheinen hier.';

  @override
  String get eventsListErrorTitle => 'Ereignisse konnten nicht geladen werden';

  @override
  String get eventsListLoadMoreFailed => 'Weitere Ereignisse konnten nicht geladen werden.';

  @override
  String get eventsListPreviewOpenDetails => 'Details öffnen';

  @override
  String eventsListShown(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Ereignisse',
      one: '1 Ereignis',
      zero: 'Keine Ereignisse',
    );
    return '$_temp0';
  }
}
