// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'locations_list_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class LocationsListL10nEn extends LocationsListL10n {
  LocationsListL10nEn([String locale = 'en']) : super(locale);

  @override
  String get locationsListTitle => 'Locations';

  @override
  String get locationsListLoading => 'Loading locations';

  @override
  String get locationsListEmptyTitle => 'No locations yet';

  @override
  String get locationsListEmptyMessage => 'New locations will show up here.';

  @override
  String get locationsListErrorTitle => 'Locations could not be loaded';

  @override
  String get locationsListLoadMoreFailed => 'Could not load more locations.';

  @override
  String get locationsListPreviewOpenDetails => 'Open details';
}

/// The translations for English (`en_XA`).
class LocationsListL10nEnXa extends LocationsListL10nEn {
  LocationsListL10nEnXa(): super('en_XA');

  @override
  String get locationsListTitle => '[Ļóçàţíóñš ~~~~]';

  @override
  String get locationsListLoading => '[Ļóàðíñĝ ļóçàţíóñš ~~~~~~~]';

  @override
  String get locationsListEmptyTitle => '[Ñó ļóçàţíóñš ýéţ ~~~~~~~]';

  @override
  String get locationsListEmptyMessage => '[Ñéŵ ļóçàţíóñš ŵíļļ šĥóŵ úþ ĥéŕé. ~~~~~~~~~~~~~]';

  @override
  String get locationsListErrorTitle => '[Ļóçàţíóñš çóúļð ñóţ ƀé ļóàðéð ~~~~~~~~~~~~]';

  @override
  String get locationsListLoadMoreFailed => '[Çóúļð ñóţ ļóàð ɱóŕé ļóçàţíóñš. ~~~~~~~~~~~~]';

  @override
  String get locationsListPreviewOpenDetails => '[Óþéñ ðéţàíļš ~~~~~]';
}
