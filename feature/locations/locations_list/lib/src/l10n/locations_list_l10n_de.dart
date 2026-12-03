// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'locations_list_l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class LocationsListL10nDe extends LocationsListL10n {
  LocationsListL10nDe([String locale = 'de']) : super(locale);

  @override
  String get locationsListTitle => 'Orte';

  @override
  String get locationsListLoading => 'Orte werden geladen';

  @override
  String get locationsListEmptyTitle => 'Noch keine Orte';

  @override
  String get locationsListEmptyMessage => 'Neue Orte erscheinen hier.';

  @override
  String get locationsListErrorTitle => 'Orte konnten nicht geladen werden';

  @override
  String get locationsListLoadMoreFailed => 'Weitere Orte konnten nicht geladen werden.';

  @override
  String get locationsListPreviewOpenDetails => 'Details öffnen';
}
